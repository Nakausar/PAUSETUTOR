# Course material: limiting the AI tutor to the textbook

PAUSE can restrict the AI tutor to the course textbook. Each task is linked to the
textbook sections it practises; the tutor receives those sections with every request
and is told to teach only from them.

The included material is the Python chapters of the National Book Foundation
Computer Science textbooks for Grade 11 and Grade 12 (40 sections, 4 units), extracted
by OCR from a scanned PDF:

| Grade | Unit | Topic | Sections |
|---|---|---|---|
| 11 | 3 | Programming Fundamentals (variables, I/O, operators, conditions, loops, lists, functions, debugging, Turtle) | 15 |
| 11 | 4 | Data and Analysis (statistical modelling, experimental design, data analysis in Python) | 6 |
| 12 | 3 | Programming paradigms, lists/tuples/sets/dictionaries, files, GUI, databases, testing and debugging | 12 |
| 12 | 4 | Machine learning, data visualisation, descriptive statistics, hypothesis testing, dashboards | 7 |

End-of-unit exercises are not included as tutor material.

## How it works

1. `curriculum_sections` holds one row per section. Only researchers (and the server) can read it.
2. On the **Tasks** page, **Book sections** links sections to a task (`tasks.curriculum_section_ids`).
3. **Tutor configuration → Course material** switches the feature on:
   * `off`: the tutor ignores the book (default).
   * `task` (recommended for studies): the tutor receives the task's sections only. Every student on a task gets the same material, so sessions are comparable.
   * `task_and_search`: as `task`, plus up to 2 sections found by full-text search on the student's question.
4. The `ai-tutor` function adds the sections and the rules in `COURSE_MATERIAL_RULES` (`supabase/functions/ai-tutor/prompts.ts`) to the system prompt, at most 24,000 characters (about 6,000 tokens) per request. Follow-up questions keep the sections of their conversation.
5. Every AI interaction stores the sections sent in `ai_interactions.curriculum_section_ids`; the full prompt is hashed in `prompt_hash`.

Tasks without linked sections are **not** restricted, and the Tasks page marks them "No book sections".

The restriction is an instruction to the language model, not a hard filter. Check a sample of
responses (for example during the pilot) for content outside the linked sections.

## Setting it up

1. Supabase → SQL Editor: run `supabase/manual/apply_2026-11_updates_2.sql` (existing project) or `full_setup.sql` (new project). This adds the table and columns.
2. Supabase → SQL Editor: run `supabase/manual/curriculum_python_grade11_12.sql`. The last query should list 4 units (15, 6, 12 and 7 sections).
3. Deploy the `ai-tutor` function (GitHub Actions does this on merge, see DEPLOYMENT.md).
4. In the app: Tasks → **Book sections** for each AI task; then Tutor configuration → Course material → **Task sections only** → Save.

## Correcting the text

The OCR text is in `supabase/curriculum/python_grade11_12.json`. Prose is accurate; code
examples contain scanning errors (for example `fori in range(10)`), and the tutor is told not
to copy them. To correct a section, edit its `content` in the JSON, then:

```bash
node scripts/curriculum-to-sql.mjs
```

and run the regenerated `supabase/manual/curriculum_python_grade11_12.sql` again in the SQL
editor (existing sections are updated). Section ids (`g11-u3-3.9`) must not change once tasks
link to them.

To add another book, create a JSON file in the same format and run
`node scripts/curriculum-to-sql.mjs your_book.json supabase/manual/curriculum_your_book.sql`.

## Research notes

* Switching the mode, editing the sections or relinking a task changes the intervention. Settle these before the study and record the setting in the methods section; `prompt_hash` changes whenever the material does.
* Use `ai_interactions.curriculum_section_ids` to report which sections the tutor used, and the Tasks export (`curriculum_section_ids`) to report each task's alignment with the syllabus.
* Textbook excerpts are sent to the AI provider with each request. Check that your use of the textbook is permitted by the publisher (National Book Foundation) and your institution.
