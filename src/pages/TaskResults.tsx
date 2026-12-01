import { useEffect, useState } from 'react';
import { Link, useParams } from 'react-router-dom';
import { ArrowLeft, Bot, Brain, ClipboardCheck, FileCode, MessageSquare } from 'lucide-react';
import { supabase } from '@/lib/supabase';
import { useAuth } from '@/lib/auth';
import type { Assessment, Session, Task } from '@/lib/types';
import { loadAiUse, type AiUseSummary } from '@/lib/learningFeedback';
import { AiUseCard, MetacognitiveFeedback } from '@/components/LearningFeedback';

export default function TaskResults() {
  const { sessionId } = useParams<{ sessionId: string }>();
  const { profile } = useAuth();
  const [session, setSession] = useState<(Session & { task?: Task }) | null>(null);
  const [assessment, setAssessment] = useState<Assessment | null>(null);
  const [aiUse, setAiUse] = useState<AiUseSummary | undefined>(undefined);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function load() {
      if (!sessionId || !profile) return;
      const { data: sessionData } = await supabase
        .from('sessions')
        .select('*, task:tasks(*)')
        .eq('id', sessionId)
        .eq('student_id', profile.id)
        .maybeSingle();
      if (!sessionData) { setLoading(false); return; }
      setSession(sessionData as Session & { task?: Task });
      const { data: assessmentData } = await supabase
        .from('assessments')
        .select('*')
        .eq('session_id', sessionId)
        .eq('status', 'approved')
        .maybeSingle();
      setAssessment((assessmentData ?? null) as Assessment | null);
      setAiUse((await loadAiUse([sessionId])).get(sessionId));
      setLoading(false);
    }
    void load();
  }, [sessionId, profile]);

  if (loading) return <div className="max-w-3xl mx-auto px-4 py-8 text-slate-400 text-sm">Loading your results...</div>;

  return (
    <div className="max-w-3xl mx-auto px-4 sm:px-6 py-6">
      <Link to="/dashboard" className="inline-flex items-center gap-1.5 text-sm text-slate-500 hover:text-slate-900 mb-4"><ArrowLeft className="w-4 h-4" /> Back to my tasks</Link>
      <h1 className="text-2xl font-bold text-slate-900">Your results</h1>
      <p className="text-sm text-slate-500 mt-0.5 mb-6">{session?.task?.title ?? 'Task'}</p>

      {!assessment && (
        <div className="bg-white border border-slate-200 rounded-xl p-8 text-center text-sm text-slate-500">
          <ClipboardCheck className="w-8 h-8 text-slate-300 mx-auto mb-3" />
          Your assessment for this task has not been published yet. Check back once your instructor has reviewed it.
        </div>
      )}

      {assessment && (
        <>
          <div className="bg-white border border-slate-200 rounded-xl p-5 mb-5">
            <h2 className="font-semibold text-slate-900 mb-4 flex items-center gap-2"><FileCode className="w-4 h-4 text-slate-400" /> Programming assessment</h2>
            <div className="flex items-baseline gap-2 mb-4">
              <span className="text-4xl font-bold text-slate-900">{assessment.approved_mark ?? '—'}</span>
              <span className="text-sm text-slate-500">/ 100</span>
            </div>
            <div className="bg-slate-50 rounded-lg p-3 text-xs text-slate-300 mb-4 h-2 overflow-hidden"><div className="h-full bg-slate-900 rounded-full" style={{ width: `${assessment.approved_mark ?? 0}%` }} /></div>
            {assessment.programming_feedback && (
              <div>
                <div className="text-xs font-medium text-slate-500 mb-1.5 flex items-center gap-1"><MessageSquare className="w-3.5 h-3.5" /> Programming feedback</div>
                <p className="text-sm text-slate-700 leading-6 whitespace-pre-wrap">{assessment.programming_feedback}</p>
              </div>
            )}
          </div>

          <div className="bg-white border border-slate-200 rounded-xl p-5 mb-5">
            <h2 className="font-semibold text-slate-900 mb-1 flex items-center gap-2"><Brain className="w-4 h-4 text-slate-400" /> Feedback on your thinking</h2>
            <p className="text-xs text-slate-500 mb-4">Qualitative ratings of your learning process, with comments from your instructor. These carry no marks.</p>
            <MetacognitiveFeedback assessment={assessment} />
          </div>

          <div className="bg-white border border-slate-200 rounded-xl p-5">
            <h2 className="font-semibold text-slate-900 mb-3 flex items-center gap-2"><Bot className="w-4 h-4 text-slate-400" /> How you used AI</h2>
            <AiUseCard summary={aiUse} aiAllowed={session?.task?.ai_allowed !== false} />
          </div>
        </>
      )}
    </div>
  );
}