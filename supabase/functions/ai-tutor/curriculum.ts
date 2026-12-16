/**
 * Course material (textbook sections) for the AI tutor.
 *
 * The ai-tutor function loads the sections linked to the task (and, in
 * `task_and_search` mode, a few more found by full-text search on the
 * student's question), and this file turns them into the prompt block.
 * Kept free of Supabase calls so it can be tested on its own.
 */

export type CurriculumMode = "off" | "task" | "task_and_search";

export interface CurriculumSection {
  id: string;
  grade: number;
  unit: number;
  unit_title: string;
  section_number: string;
  title: string;
  sort_order: number;
  content: string;
}

/** Upper bound on course text per request (about 6,000 tokens). */
export const MAX_MATERIAL_CHARS = 24000;
/** A single long section is shortened to this length. */
export const MAX_SECTION_CHARS = 10000;
/** Extra sections found by search in `task_and_search` mode. */
export const MAX_SEARCH_SECTIONS = 2;

export function parseMode(value: unknown): CurriculumMode {
  return value === "task" || value === "task_and_search" ? value : "off";
}

/** Linked sections first (in the order given), then search results, no duplicates. */
export function orderSectionIds(linked: string[], searched: string[]): string[] {
  return [...new Set([...linked, ...searched])];
}

function attr(value: string | number): string {
  return String(value).replace(/["<>\n]/g, " ").trim();
}

/** How the student should be told where to read: "Grade 11, Unit 3, Section 3.9 Iteration and Loop". */
export function sectionLabel(s: CurriculumSection): string {
  const part = /^\d/.test(s.section_number) ? `Section ${s.section_number} ${s.title}` : s.title;
  return `Grade ${s.grade}, Unit ${s.unit} (${s.unit_title}), ${part}`;
}

/**
 * Builds the course-material block in the order of `orderedIds`, within the
 * character budget. Returns the ids actually included (for the research log).
 */
export function buildCourseMaterial(sections: CurriculumSection[], orderedIds: string[]): { ids: string[]; text: string } {
  const byId = new Map(sections.map((s) => [s.id, s]));
  const ids: string[] = [];
  const blocks: string[] = [];
  let used = 0;
  for (const id of orderedIds) {
    const s = byId.get(id);
    if (!s || ids.includes(id)) continue;
    let body = s.content.replace(/<\/?section\b[^>]*>/gi, "").trim();
    if (body.length > MAX_SECTION_CHARS) body = `${body.slice(0, MAX_SECTION_CHARS)}\n[... rest of this section shortened]`;
    const block = `<section id="${attr(s.id)}" label="${attr(sectionLabel(s))}">\n${body}\n</section>`;
    // A single section always fits (MAX_SECTION_CHARS < MAX_MATERIAL_CHARS); later ones may not.
    if (used + block.length > MAX_MATERIAL_CHARS) break;
    blocks.push(block);
    ids.push(id);
    used += block.length;
  }
  return { ids, text: blocks.join("\n\n") };
}
