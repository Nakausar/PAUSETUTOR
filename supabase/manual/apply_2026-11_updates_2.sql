/*
  PAUSE AI Tutor: research additions (second update, November 2026)
  ===================================================================

  For a project that already has the PAUSE tables, i.e. set up with
  full_setup.sql or apply_2026-11_updates.sql before 2026-11-08.
  (A new, empty project only needs full_setup.sql, which already includes this.)

  Paste this whole file into Supabase → SQL Editor → New query and click Run.
  It runs as one transaction and is safe to run again.

  Contents (identical to these files in supabase/migrations/):
    20261108090000_no_ai_tasks.sql
    20261109090000_surveys.sql
    20261201090000_metacognitive_feedback_comments.sql
    20261216090000_curriculum_sections.sql
*/

BEGIN;

-- ================================================================
-- 20261108090000_no_ai_tasks.sql
-- ================================================================
/*
# Tasks without the AI tutor

`tasks.ai_allowed` (default true). When false, the student works
Plan → Attempt → Evaluate: the Use AI and Scrutinise phases stay locked and
the ai-tutor function refuses requests for the task. Use it for an unaided
final task (a learning-outcome measure) or for a comparison condition.
Only researchers can change it (existing tasks_update_researcher policy).
*/

ALTER TABLE public.tasks ADD COLUMN IF NOT EXISTS ai_allowed boolean NOT NULL DEFAULT true;

-- ================================================================
-- 20261109090000_surveys.sql
-- ================================================================
/*
# Pre/post questionnaires

1. `surveys`: questionnaire definitions created by researchers.
   - `kind`: 'pre' (shown before the first task), 'post' (shown once all
     assigned tasks are completed) or 'other' (always available).
   - `required_before_tasks`: for 'pre' surveys, students cannot start a task
     until they have submitted it.
   - `items`: JSON array of questions:
       { "id": "q1", "text": "...", "type": "likert5" | "likert7" | "choice" | "text",
         "options": ["..."] (choice only), "required": true,
         "scale": "sus" (optional, used to compute SUS scores in exports) }
   - Only `active` surveys are shown to students.

2. `survey_responses`: one submission per student per survey.
   - `answers`: JSON object { item id: value }.
   - `participant_id` is always copied from the student's profile by a trigger,
     so it cannot be forged from the browser.
   - Students can insert and read only their own response, cannot change it
     after submitting, and cannot see other students' responses. Researchers
     can read all responses.
*/

CREATE TABLE IF NOT EXISTS public.surveys (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  description text NOT NULL DEFAULT '',
  kind text NOT NULL DEFAULT 'pre' CHECK (kind IN ('pre', 'post', 'other')),
  required_before_tasks boolean NOT NULL DEFAULT false,
  items jsonb NOT NULL DEFAULT '[]'::jsonb CHECK (jsonb_typeof(items) = 'array'),
  active boolean NOT NULL DEFAULT false,
  created_by uuid DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE SET NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.surveys ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "surveys_read_active_or_researcher" ON public.surveys;
CREATE POLICY "surveys_read_active_or_researcher" ON public.surveys FOR SELECT
  TO authenticated USING (active OR public.is_current_user_researcher());

DROP POLICY IF EXISTS "surveys_researcher_insert" ON public.surveys;
CREATE POLICY "surveys_researcher_insert" ON public.surveys FOR INSERT
  TO authenticated WITH CHECK (public.is_current_user_researcher());

DROP POLICY IF EXISTS "surveys_researcher_update" ON public.surveys;
CREATE POLICY "surveys_researcher_update" ON public.surveys FOR UPDATE
  TO authenticated USING (public.is_current_user_researcher()) WITH CHECK (public.is_current_user_researcher());

DROP POLICY IF EXISTS "surveys_researcher_delete" ON public.surveys;
CREATE POLICY "surveys_researcher_delete" ON public.surveys FOR DELETE
  TO authenticated USING (public.is_current_user_researcher());

CREATE TABLE IF NOT EXISTS public.survey_responses (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  survey_id uuid NOT NULL REFERENCES public.surveys(id) ON DELETE CASCADE,
  student_id uuid NOT NULL DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE,
  participant_id text NOT NULL DEFAULT '',
  answers jsonb NOT NULL DEFAULT '{}'::jsonb CHECK (jsonb_typeof(answers) = 'object'),
  started_at timestamptz,
  submitted_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (survey_id, student_id)
);

ALTER TABLE public.survey_responses ENABLE ROW LEVEL SECURITY;

-- participant_id always comes from the profile, never from the browser.
CREATE OR REPLACE FUNCTION public.set_survey_response_participant()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  SELECT participant_id INTO NEW.participant_id FROM public.profiles WHERE id = NEW.student_id;
  IF NEW.participant_id IS NULL THEN
    RAISE EXCEPTION 'No profile for this user';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS survey_responses_set_participant ON public.survey_responses;
CREATE TRIGGER survey_responses_set_participant
  BEFORE INSERT ON public.survey_responses
  FOR EACH ROW EXECUTE FUNCTION public.set_survey_response_participant();

DROP POLICY IF EXISTS "survey_responses_insert_own" ON public.survey_responses;
CREATE POLICY "survey_responses_insert_own" ON public.survey_responses FOR INSERT
  TO authenticated WITH CHECK (
    student_id = auth.uid()
    AND EXISTS (SELECT 1 FROM public.surveys s WHERE s.id = survey_id AND s.active)
  );

DROP POLICY IF EXISTS "survey_responses_select_own_or_researcher" ON public.survey_responses;
CREATE POLICY "survey_responses_select_own_or_researcher" ON public.survey_responses FOR SELECT
  TO authenticated USING (student_id = auth.uid() OR public.is_current_user_researcher());

-- No UPDATE or DELETE policies: a submitted questionnaire cannot be changed
-- from the app (researchers can correct data in the SQL editor if needed).

-- ================================================================
-- 20261201090000_metacognitive_feedback_comments.sql
-- ================================================================
/*
  # Written researcher feedback per metacognitive category

  Adds an optional comment for each of the four metacognitive ratings
  (Planning, Monitoring and Attempt, Critical Scrutiny of AI, Evaluation).

  - Ratings stay qualitative categories; these columns only hold text.
  - No policy changes: the existing researcher-only write policies and the
    student "own approved rows only" read policy also cover these columns,
    so a student sees a comment only after the assessment is approved.
*/

ALTER TABLE assessments ADD COLUMN IF NOT EXISTS metacog_planning_feedback text;
ALTER TABLE assessments ADD COLUMN IF NOT EXISTS metacog_monitoring_feedback text;
ALTER TABLE assessments ADD COLUMN IF NOT EXISTS metacog_scrutiny_feedback text;
ALTER TABLE assessments ADD COLUMN IF NOT EXISTS metacog_evaluation_feedback text;

-- ================================================================
-- 20261216090000_curriculum_sections.sql
-- ================================================================
/*
# Course material (textbook chapters) for the AI tutor

Lets researchers link each task to sections of the course textbook, so the AI
tutor teaches only from those sections.

1. `curriculum_sections`: one row per textbook section (OCR text of the
   National Book Foundation Computer Science Grade 11 and 12 Python chapters).
   Load the rows with `supabase/manual/curriculum_python_grade11_12.sql`.
   Researchers can read them (for the task form); students cannot. The
   ai-tutor function reads them with the service role.
2. `tasks.curriculum_section_ids`: the sections a task practises.
3. `ai_interactions.curriculum_section_ids`: the sections that were sent to the
   AI with each request (research log; the full prompt is hashed in prompt_hash).
4. `system_settings.curriculum_mode`:
   - `off` (default): the tutor works as before, without the book.
   - `task`: the tutor receives the task's linked sections and may teach only
     from them. Same material for every student on a task (reproducible).
   - `task_and_search`: as `task`, plus up to 2 more sections found by
     full-text search on the student's question.
5. `search_curriculum()`: full-text search used by the ai-tutor function only.

Safe to run again.
*/

CREATE TABLE IF NOT EXISTS public.curriculum_sections (
  id text PRIMARY KEY,
  grade integer NOT NULL,
  unit integer NOT NULL,
  unit_title text NOT NULL,
  section_number text NOT NULL,
  title text NOT NULL,
  sort_order integer NOT NULL DEFAULT 0,
  pdf_pages text NOT NULL DEFAULT '',
  content text NOT NULL,
  source text NOT NULL DEFAULT '',
  search tsvector GENERATED ALWAYS AS (to_tsvector('english', title || ' ' || content)) STORED,
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS curriculum_sections_search_idx ON public.curriculum_sections USING gin (search);
CREATE INDEX IF NOT EXISTS curriculum_sections_order_idx ON public.curriculum_sections (grade, unit, sort_order);

ALTER TABLE public.curriculum_sections ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "curriculum_select_researcher" ON public.curriculum_sections;
CREATE POLICY "curriculum_select_researcher" ON public.curriculum_sections FOR SELECT
  TO authenticated USING (
    EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'researcher')
  );
-- No insert/update/delete policies: rows are loaded with the SQL editor (service role).

ALTER TABLE public.tasks
  ADD COLUMN IF NOT EXISTS curriculum_section_ids text[] NOT NULL DEFAULT '{}';

ALTER TABLE public.ai_interactions
  ADD COLUMN IF NOT EXISTS curriculum_section_ids text[] NOT NULL DEFAULT '{}';

ALTER TABLE public.system_settings
  ADD COLUMN IF NOT EXISTS curriculum_mode text NOT NULL DEFAULT 'off';

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'system_settings_curriculum_mode_check') THEN
    ALTER TABLE public.system_settings
      ADD CONSTRAINT system_settings_curriculum_mode_check
      CHECK (curriculum_mode IN ('off', 'task', 'task_and_search'));
  END IF;
END $$;

-- Any word of the question may match (OR), ranked by relevance.
CREATE OR REPLACE FUNCTION public.search_curriculum(q text, grades integer[] DEFAULT NULL, max_results integer DEFAULT 2)
RETURNS TABLE (id text, rank real)
LANGUAGE sql
STABLE
SET search_path = public
AS $$
  WITH query AS (
    SELECT NULLIF(replace(plainto_tsquery('english', coalesce(q, ''))::text, '&', '|'), '')::tsquery AS tq
  )
  SELECT c.id, ts_rank(c.search, query.tq) AS rank
  FROM public.curriculum_sections c, query
  WHERE query.tq IS NOT NULL
    AND c.search @@ query.tq
    AND (grades IS NULL OR c.grade = ANY (grades))
  ORDER BY rank DESC, c.sort_order
  LIMIT greatest(0, least(coalesce(max_results, 2), 5));
$$;

REVOKE ALL ON FUNCTION public.search_curriculum(text, integer[], integer) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.search_curriculum(text, integer[], integer) TO service_role;

COMMIT;
