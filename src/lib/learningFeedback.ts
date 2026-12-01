import { supabase } from '@/lib/supabase';
import { AI_CATEGORY_LABELS } from '@/lib/constants';
import type { AICategory, Assessment, MetacognitiveRating } from '@/lib/types';

/**
 * Student-facing learning feedback: the researcher's metacognitive ratings
 * (qualitative categories, never numbers) with optional written comments,
 * and a descriptive summary of how the student used AI in each task.
 */

export const RATING_LABELS: Record<MetacognitiveRating, string> = {
  excellent: 'Excellent',
  good: 'Good',
  needs_improvement: 'Needs Improvement',
  not_observed: 'Not Observed',
  not_applicable: 'Not Applicable',
};

export const RATING_STYLES: Record<MetacognitiveRating, string> = {
  excellent: 'bg-emerald-100 text-emerald-800 border-emerald-200',
  good: 'bg-sky-100 text-sky-800 border-sky-200',
  needs_improvement: 'bg-amber-100 text-amber-800 border-amber-200',
  not_observed: 'bg-slate-100 text-slate-600 border-slate-200',
  not_applicable: 'bg-slate-50 text-slate-400 border-slate-200',
};

type RatingKey = 'metacog_planning' | 'metacog_monitoring' | 'metacog_scrutiny' | 'metacog_evaluation';
type CommentKey = 'metacog_planning_feedback' | 'metacog_monitoring_feedback' | 'metacog_scrutiny_feedback' | 'metacog_evaluation_feedback';

export const META_CATEGORIES: { key: RatingKey; commentKey: CommentKey; label: string }[] = [
  { key: 'metacog_planning', commentKey: 'metacog_planning_feedback', label: 'Planning' },
  { key: 'metacog_monitoring', commentKey: 'metacog_monitoring_feedback', label: 'Monitoring and Attempt' },
  { key: 'metacog_scrutiny', commentKey: 'metacog_scrutiny_feedback', label: 'Critical Scrutiny of AI' },
  { key: 'metacog_evaluation', commentKey: 'metacog_evaluation_feedback', label: 'Evaluation' },
];

export function metacogItems(a: Assessment) {
  return META_CATEGORIES.map(({ key, commentKey, label }) => ({
    label,
    rating: a[key],
    comment: (a[commentKey] ?? '').trim(),
  }));
}

export interface AiUseSummary {
  /** Separate AI conversations started (follow-up questions are counted inside their conversation). */
  requests: number;
  followUps: number;
  /** Did the student run their own code before their first AI request? null when no AI was used. */
  triedFirst: boolean | null;
  /** Conversations in which the student completed a scrutiny of the AI response. */
  checked: number;
  byType: { label: string; count: number }[];
}

const RUN_EVENTS = ['CODE_RUN', 'ERROR', 'EXECUTION_ERROR'];

/** Loads the signed-in student's own AI use per session (row-level security limits rows to the student). */
export async function loadAiUse(sessionIds: string[]): Promise<Map<string, AiUseSummary>> {
  const result = new Map<string, AiUseSummary>();
  if (sessionIds.length === 0) return result;

  const [ai, scrutiny, runs] = await Promise.all([
    supabase.from('ai_interactions').select('id, session_id, category, created_at, parent_interaction_id').in('session_id', sessionIds),
    supabase.from('scrutiny_responses').select('session_id, ai_interaction_id').in('session_id', sessionIds),
    supabase.from('event_logs').select('session_id, timestamp').in('session_id', sessionIds).in('event_type', RUN_EVENTS),
  ]);

  type AiRow = { id: string; session_id: string; category: AICategory; created_at: string; parent_interaction_id: string | null };
  const aiRows = (ai.data ?? []) as AiRow[];
  const rootOf = new Map<string, string>();
  aiRows.forEach((r) => rootOf.set(r.id, r.parent_interaction_id ?? r.id));

  const checkedRoots = new Set<string>();
  (scrutiny.data ?? []).forEach((s: { ai_interaction_id: string | null }) => {
    if (s.ai_interaction_id && rootOf.has(s.ai_interaction_id)) checkedRoots.add(rootOf.get(s.ai_interaction_id)!);
  });

  for (const sessionId of sessionIds) {
    const rows = aiRows.filter((r) => r.session_id === sessionId);
    const roots = rows.filter((r) => !r.parent_interaction_id);
    const firstAi = rows.reduce<number | null>((min, r) => {
      const t = Date.parse(r.created_at);
      return min === null || t < min ? t : min;
    }, null);
    const sessionRuns = (runs.data ?? []).filter((e: { session_id: string }) => e.session_id === sessionId) as { timestamp: string }[];
    const counts = new Map<string, number>();
    roots.forEach((r) => {
      const label = AI_CATEGORY_LABELS[r.category] ?? r.category;
      counts.set(label, (counts.get(label) ?? 0) + 1);
    });
    result.set(sessionId, {
      requests: roots.length,
      followUps: rows.length - roots.length,
      triedFirst: firstAi === null ? null : sessionRuns.some((e) => Date.parse(e.timestamp) < firstAi),
      checked: roots.filter((r) => checkedRoots.has(r.id)).length,
      byType: Array.from(counts.entries()).map(([label, count]) => ({ label, count })).sort((a, b) => b.count - a.count),
    });
  }
  return result;
}
