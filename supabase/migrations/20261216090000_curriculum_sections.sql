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
