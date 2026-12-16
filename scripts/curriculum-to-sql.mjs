#!/usr/bin/env node
// Turns a curriculum JSON file (supabase/curriculum/*.json) into SQL that loads
// its sections into public.curriculum_sections. Run after editing the JSON:
//   node scripts/curriculum-to-sql.mjs [input.json] [output.sql]
// Then paste the output file into Supabase -> SQL Editor and click Run.
import { readFileSync, writeFileSync } from 'node:fs';

const input = process.argv[2] ?? 'supabase/curriculum/python_grade11_12.json';
const output = process.argv[3] ?? 'supabase/manual/curriculum_python_grade11_12.sql';
const doc = JSON.parse(readFileSync(input, 'utf8'));
const TAG = '$pause_text$';

const text = (value) => {
  const s = String(value ?? '');
  if (s.includes(TAG)) throw new Error(`Text contains the reserved marker ${TAG}`);
  return `${TAG}${s}${TAG}`;
};
const ids = new Set();
const rows = doc.sections.map((s) => {
  for (const key of ['id', 'grade', 'unit', 'unit_title', 'section_number', 'title', 'content']) {
    if (s[key] === undefined || s[key] === '') throw new Error(`Section ${s.id ?? '?'} is missing "${key}"`);
  }
  if (ids.has(s.id)) throw new Error(`Duplicate section id ${s.id}`);
  ids.add(s.id);
  return `(${text(s.id)}, ${Number(s.grade)}, ${Number(s.unit)}, ${text(s.unit_title)}, ${text(s.section_number)}, ${text(s.title)}, ${Number(s.sort_order ?? 0)}, ${text(s.pdf_pages ?? '')}, ${text(s.content)}, ${text(doc.source ?? '')})`;
});

const sql = `/*
  PAUSE AI Tutor: course material
  Source: ${doc.source ?? input}
  Generated from ${input} by scripts/curriculum-to-sql.mjs. Do not edit by hand;
  edit the JSON and run the script again.

  Requires the migration 20261216090000_curriculum_sections.sql.
  Paste into Supabase -> SQL Editor -> New query and click Run. Safe to run again:
  existing sections are updated; sections no longer in the file are left alone.
*/
BEGIN;

INSERT INTO public.curriculum_sections
  (id, grade, unit, unit_title, section_number, title, sort_order, pdf_pages, content, source)
VALUES
${rows.join(',\n')}
ON CONFLICT (id) DO UPDATE SET
  grade = EXCLUDED.grade, unit = EXCLUDED.unit, unit_title = EXCLUDED.unit_title,
  section_number = EXCLUDED.section_number, title = EXCLUDED.title, sort_order = EXCLUDED.sort_order,
  pdf_pages = EXCLUDED.pdf_pages, content = EXCLUDED.content, source = EXCLUDED.source,
  updated_at = now();

COMMIT;

SELECT grade, unit, count(*) AS sections FROM public.curriculum_sections GROUP BY grade, unit ORDER BY grade, unit;
`;
writeFileSync(output, sql);
console.log(`Wrote ${output} (${rows.length} sections)`);
