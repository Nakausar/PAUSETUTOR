import { useEffect, useMemo, useState } from 'react';
import { AlertTriangle, BookOpen, Save, X } from 'lucide-react';
import { supabase } from '@/lib/supabase';
import type { Task } from '@/lib/types';

interface SectionRow {
  id: string;
  grade: number;
  unit: number;
  unit_title: string;
  section_number: string;
  title: string;
  pdf_pages: string;
  sort_order: number;
  chars: number;
}

/** Same budget as MAX_MATERIAL_CHARS in supabase/functions/ai-tutor/curriculum.ts. */
const MATERIAL_BUDGET_CHARS = 24000;
const SECTION_CAP_CHARS = 10000;

/** Lets a researcher choose the textbook sections the AI tutor may teach from for one task. */
export default function CurriculumPicker({ task, onClose, onSaved }: { task: Task; onClose: () => void; onSaved: () => void }) {
  const [sections, setSections] = useState<SectionRow[]>([]);
  const [selected, setSelected] = useState<string[]>(task.curriculum_section_ids ?? []);
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState('');

  useEffect(() => {
    supabase
      .from('curriculum_sections')
      .select('id, grade, unit, unit_title, section_number, title, pdf_pages, sort_order, content')
      .order('grade').order('unit').order('sort_order')
      .then(({ data, error: loadError }) => {
        if (loadError) setError('Could not load the course material. Has the course-material database update been applied?');
        setSections(((data ?? []) as (Omit<SectionRow, 'chars'> & { content: string })[]).map(({ content, ...rest }) => ({ ...rest, chars: Math.min(content.length, SECTION_CAP_CHARS) })));
        setLoading(false);
      });
  }, []);

  const units = useMemo(() => {
    const groups = new Map<string, { label: string; rows: SectionRow[] }>();
    for (const s of sections) {
      const key = `${s.grade}-${s.unit}`;
      if (!groups.has(key)) groups.set(key, { label: `Grade ${s.grade} · Unit ${s.unit}: ${s.unit_title}`, rows: [] });
      groups.get(key)!.rows.push(s);
    }
    return [...groups.values()];
  }, [sections]);

  const selectedChars = sections.filter((s) => selected.includes(s.id)).reduce((sum, s) => sum + s.chars + 120, 0);
  const overBudget = selectedChars > MATERIAL_BUDGET_CHARS;

  function toggle(id: string) {
    setSelected((cur) => (cur.includes(id) ? cur.filter((x) => x !== id) : [...cur, id]));
  }

  async function save() {
    setSaving(true);
    setError('');
    // Keep the book's order so the most basic sections come first if the budget runs out.
    const ordered = sections.filter((s) => selected.includes(s.id)).map((s) => s.id);
    const { error: saveError } = await supabase.from('tasks').update({ curriculum_section_ids: ordered }).eq('id', task.id);
    setSaving(false);
    if (saveError) {
      setError(`Could not save: ${saveError.message}`);
      return;
    }
    onSaved();
    onClose();
  }

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/40 px-4" role="presentation">
      <div className="w-full max-w-2xl bg-white rounded-xl border border-slate-200 shadow-xl p-5 max-h-[90vh] flex flex-col" role="dialog" aria-modal="true" aria-labelledby="curriculum-title">
        <div className="flex items-start justify-between gap-4 mb-3">
          <div>
            <h2 id="curriculum-title" className="text-lg font-semibold text-slate-900 flex items-center gap-2"><BookOpen className="w-5 h-5" /> Book sections for the AI tutor</h2>
            <p className="text-sm text-slate-500 mt-1">Task: <span className="font-medium text-slate-700">{task.title}</span></p>
            <p className="text-xs text-slate-500 mt-1">The tutor teaches only from the sections you tick (when Course material is switched on in Tutor configuration). Tick the sections this task practises, usually 1–3.</p>
          </div>
          <button onClick={onClose} aria-label="Close" className="text-slate-400 hover:text-slate-700"><X className="w-5 h-5" /></button>
        </div>

        <div className="border border-slate-200 rounded-lg overflow-y-auto flex-1">
          {loading && <p className="p-4 text-sm text-slate-500">Loading course material...</p>}
          {!loading && sections.length === 0 && !error && <p className="p-4 text-sm text-slate-500">No course material loaded yet. Run supabase/manual/curriculum_python_grade11_12.sql in the Supabase SQL editor.</p>}
          {units.map((u) => (
            <div key={u.label}>
              <div className="px-4 py-2 bg-slate-50 text-xs font-semibold text-slate-700 border-b border-slate-100 sticky top-0">{u.label}</div>
              {u.rows.map((s) => (
                <label key={s.id} className="flex items-center gap-3 px-4 py-2 border-b last:border-b-0 border-slate-100 cursor-pointer hover:bg-slate-50 text-sm">
                  <input type="checkbox" checked={selected.includes(s.id)} onChange={() => toggle(s.id)} className="h-4 w-4 rounded border-slate-300" />
                  <span className="font-mono text-xs text-slate-500 w-14 shrink-0">{/^\d/.test(s.section_number) ? s.section_number : ''}</span>
                  <span className="text-slate-800 flex-1">{s.title}</span>
                  <span className="text-xs text-slate-400 shrink-0">PDF p. {s.pdf_pages}</span>
                </label>
              ))}
            </div>
          ))}
        </div>

        <div className="mt-3 text-xs text-slate-500">
          {selected.length} section(s) selected · about {Math.round(selectedChars / 1000)}k of {MATERIAL_BUDGET_CHARS / 1000}k characters
        </div>
        {overBudget && (
          <div className="mt-2 flex items-start gap-2 bg-amber-50 border border-amber-200 text-amber-800 rounded-lg p-2.5 text-xs">
            <AlertTriangle className="w-4 h-4 shrink-0" /> Too much text for one AI request. Only the first sections (in book order) will be sent. Choose fewer sections.
          </div>
        )}
        {error && <div className="mt-2 bg-red-50 border border-red-200 text-red-700 rounded-lg p-2.5 text-sm">{error}</div>}

        <div className="flex justify-end gap-2 mt-4">
          <button onClick={() => setSelected([])} disabled={saving} className="mr-auto px-3 py-2 rounded-lg text-sm text-slate-500 hover:text-slate-900 underline disabled:opacity-50">Clear all</button>
          <button onClick={onClose} disabled={saving} className="px-4 py-2 rounded-lg border border-slate-300 text-sm text-slate-700 hover:bg-slate-50 disabled:opacity-50">Cancel</button>
          <button onClick={() => void save()} disabled={saving || loading} className="flex items-center gap-2 px-4 py-2 rounded-lg bg-slate-900 text-white text-sm font-medium hover:bg-slate-800 disabled:opacity-50">
            <Save className="w-4 h-4" /> {saving ? 'Saving...' : 'Save sections'}
          </button>
        </div>
      </div>
    </div>
  );
}
