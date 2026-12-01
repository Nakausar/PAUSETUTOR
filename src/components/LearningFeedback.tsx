import { Bot, CheckCircle2, CircleDashed, MessageSquare } from 'lucide-react';
import { RATING_LABELS, RATING_STYLES, metacogItems, type AiUseSummary } from '@/lib/learningFeedback';
import type { Assessment } from '@/lib/types';

/** Four qualitative metacognitive ratings, each with the researcher's optional comment. */
export function MetacognitiveFeedback({ assessment }: { assessment: Assessment }) {
  return (
    <div className="space-y-2.5">
      {metacogItems(assessment).map(({ label, rating, comment }) => (
        <div key={label} className="bg-slate-50 rounded-lg p-3">
          <div className="flex items-center justify-between gap-3">
            <span className="text-sm font-medium text-slate-700">{label}</span>
            <span className={`px-2.5 py-1 rounded-md border text-xs font-medium shrink-0 ${rating ? RATING_STYLES[rating] : 'bg-slate-50 text-slate-400 border-slate-200'}`}>
              {rating ? RATING_LABELS[rating] : '—'}
            </span>
          </div>
          {comment && (
            <p className="mt-2 text-sm text-slate-600 leading-6 whitespace-pre-wrap flex gap-1.5">
              <MessageSquare className="w-3.5 h-3.5 mt-1 shrink-0 text-slate-400" aria-hidden="true" />
              <span>{comment}</span>
            </p>
          )}
        </div>
      ))}
    </div>
  );
}

/** Descriptive summary of AI use in one task. Framed around habits, not amounts. */
export function AiUseCard({ summary, aiAllowed }: { summary: AiUseSummary | undefined; aiAllowed: boolean }) {
  if (!aiAllowed) return <p className="text-sm text-slate-500">AI help was not available for this task.</p>;
  if (!summary || summary.requests === 0) return <p className="text-sm text-slate-500">You completed this task without asking AI for help.</p>;

  return (
    <div className="space-y-2 text-sm text-slate-700">
      <Habit
        done={summary.triedFirst === true}
        text={summary.triedFirst ? 'You ran your own code before asking AI' : 'You asked AI before running your own code'}
      />
      <Habit
        done={summary.checked === summary.requests}
        text={`You checked ${summary.checked} of ${summary.requests} AI ${summary.requests === 1 ? 'response' : 'responses'} in the Scrutinise phase`}
      />
      <div className="flex items-start gap-2 pt-1">
        <Bot className="w-4 h-4 mt-0.5 shrink-0 text-slate-400" aria-hidden="true" />
        <span>
          You asked for: {summary.byType.map((t) => `${t.label.toLowerCase()} (${t.count})`).join(', ')}
          {summary.followUps > 0 && <span className="text-slate-500">, with {summary.followUps} follow-up {summary.followUps === 1 ? 'question' : 'questions'}</span>}
        </span>
      </div>
    </div>
  );
}

function Habit({ done, text }: { done: boolean; text: string }) {
  return (
    <div className="flex items-start gap-2">
      {done
        ? <CheckCircle2 className="w-4 h-4 mt-0.5 shrink-0 text-emerald-600" aria-hidden="true" />
        : <CircleDashed className="w-4 h-4 mt-0.5 shrink-0 text-amber-600" aria-hidden="true" />}
      <span>{text}</span>
    </div>
  );
}
