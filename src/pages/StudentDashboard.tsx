import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { CheckCircle2, ClipboardCheck, ClipboardList, Inbox, Lock, Play, ChevronRight, Award, Clock, FileCode, Bot, Brain, Sparkles } from 'lucide-react';
import { supabase } from '@/lib/supabase';
import { useAuth } from '@/lib/auth';
import PhaseProgress from '@/components/PhaseProgress';
import { PHASE_LABELS } from '@/lib/constants';
import type { Assessment, Session, Task, TaskAssignment, PausePhase } from '@/lib/types';
import { loadSurveyStatus, type SurveyStatus } from '@/lib/surveyGate';
import { loadAiUse, type AiUseSummary } from '@/lib/learningFeedback';
import { AiUseCard, MetacognitiveFeedback } from '@/components/LearningFeedback';

interface DashboardTask {
  session: Session | null;
  task: Task;
  assignment: TaskAssignment;
}

export default function StudentDashboard() {
  const { profile } = useAuth();
  const [tasks, setTasks] = useState<DashboardTask[]>([]);
  const [assessments, setAssessments] = useState<Map<string, Assessment>>(new Map());
  const [surveyStatus, setSurveyStatus] = useState<SurveyStatus>({ pending: [], blocking: [] });
  const [aiUse, setAiUse] = useState<Map<string, AiUseSummary>>(new Map());
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (!profile) return;
    loadDashboard();
  }, [profile]);

  async function loadDashboard() {
    if (!profile) return;
    const [assignments, sessions, approvedAssessments] = await Promise.all([
      supabase.from('task_assignments').select('*, task:tasks(*)').eq('student_id', profile.id).order('assigned_at', { ascending: false }),
      supabase.from('sessions').select('*, task:tasks(*)').eq('student_id', profile.id).order('started_at', { ascending: false }),
      supabase.from('assessments').select('*').eq('student_id', profile.id).eq('status', 'approved'),
    ]);

    const sessionMap = new Map<string, Session>();
    (sessions.data ?? []).forEach((s) => sessionMap.set(s.task_id, s as Session));

    const dashboardTasks: DashboardTask[] = (assignments.data ?? []).map((a) => ({
      assignment: a as TaskAssignment,
      task: a.task as Task,
      session: sessionMap.get(a.task_id) ?? null,
    }));

    const assessmentMap = new Map<string, Assessment>();
    (approvedAssessments.data ?? []).forEach((a) => assessmentMap.set(a.session_id, a as Assessment));

    const completedSessionIds = dashboardTasks.filter((t) => t.session?.status === 'completed').map((t) => t.session!.id);
    setAiUse(await loadAiUse(completedSessionIds));

    setTasks(dashboardTasks);
    setAssessments(assessmentMap);
    const allDone = dashboardTasks.length > 0 && dashboardTasks.every((t) => t.session?.status === 'completed');
    setSurveyStatus(await loadSurveyStatus(profile.id, allDone));
    setLoading(false);
  }

  const completed = tasks.filter((t) => t.session?.status === 'completed');
  const inProgress = tasks.filter((t) => t.session && t.session.status !== 'completed');
  const notStarted = tasks.filter((t) => !t.session);
  const graded = completed.filter((t) => t.session && assessments.has(t.session.id));
  const pendingCount = inProgress.length + notStarted.length;

  function getCompletedPhases(session: Session): Set<PausePhase> {
    const phases = new Set<PausePhase>();
    const order: PausePhase[] = ['plan', 'attempt', 'use_ai', 'scrutinise', 'evaluate', 'completed'];
    const idx = order.indexOf(session.current_phase);
    for (let i = 0; i < idx; i++) phases.add(order[i] as PausePhase);
    return phases;
  }

  if (loading) {
    return <div className="max-w-5xl mx-auto px-4 py-8"><div className="text-slate-400 text-sm">Loading your tasks...</div></div>;
  }

  return (
    <div className="max-w-5xl mx-auto px-4 sm:px-6 py-6 space-y-6">
      {/* Header */}
      <div>
        <h1 className="text-xl font-bold text-navy-900">My Tasks</h1>
        <p className="text-sm text-slate-500 mt-0.5">
          Participant ID: <span className="font-mono font-medium text-slate-700">{profile?.participant_id}</span>
        </p>
      </div>

      {/* Questionnaires */}
      {surveyStatus.pending.length > 0 && (
        <section aria-labelledby="surveys-heading" className="bg-amber-50 border border-amber-200 rounded-xl p-5">
          <h2 id="surveys-heading" className="text-base font-bold text-navy-900 flex items-center gap-2"><ClipboardList className="w-4 h-4" /> Questionnaires to complete</h2>
          {surveyStatus.blocking.length > 0 && <p className="text-sm text-amber-900 mt-1">Please complete this before starting your tasks.</p>}
          <div className="mt-3 flex flex-wrap gap-2">
            {surveyStatus.pending.map((s) => (
              <Link key={s.id} to={`/survey/${s.id}`} className="inline-flex items-center gap-2 bg-slate-900 text-white px-4 py-2 rounded-lg text-sm font-medium hover:bg-slate-800">
                {s.title} <ChevronRight className="w-4 h-4" />
              </Link>
            ))}
          </div>
        </section>
      )}

      {/* Summary tiles */}
      <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
        <SummaryTile icon={<FileCode className="w-4 h-4 text-blue-600" />} label="My assigned tasks" value={String(tasks.length)} />
        <SummaryTile icon={<CheckCircle2 className="w-4 h-4 text-emerald-600" />} label="Completed assignments" value={String(completed.length)} />
        <SummaryTile icon={<Clock className="w-4 h-4 text-amber-600" />} label="Pending assignments" value={String(pendingCount)} />
        <SummaryTile icon={<Award className="w-4 h-4 text-blue-600" />} label="Graded assignments" value={String(graded.length)} />
      </div>

      {/* Approved grades + instructor feedback */}
      {graded.length > 0 && (
        <section aria-labelledby="grades-heading" className="bg-white rounded-xl border border-slate-200 p-5">
          <h2 id="grades-heading" className="text-base font-bold text-navy-900 mb-4">Approved grades and instructor feedback</h2>
          <div className="space-y-3">
            {graded.map(({ task, session }) => {
              const a = assessments.get(session!.id)!;
              return (
                <div key={session!.id} className="border border-slate-100 rounded-lg p-4">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <h3 className="font-semibold text-navy-900">{task.title}{task.ai_allowed === false && <span className="ml-2 align-middle text-xs font-medium px-2 py-0.5 rounded-full bg-slate-900 text-white">No AI</span>}</h3>
                    <span className="text-lg font-bold text-blue-700">{a.approved_mark ?? '—'}/100</span>
                  </div>
                  {a.programming_feedback && a.programming_feedback.trim().length > 0 && (
                    <div className="mt-2 border-t border-slate-100 pt-2">
                      <div className="text-xs font-medium text-slate-500 mb-1">Instructor feedback</div>
                      <p className="text-sm text-slate-700 leading-6">{a.programming_feedback}</p>
                    </div>
                  )}
                  <Link to={`/task/${session!.id}/results`} className="mt-2 inline-flex items-center gap-1 text-xs font-medium text-blue-600 hover:text-blue-800">
                    <ClipboardCheck className="w-3.5 h-3.5" /> View full results
                  </Link>
                </div>
              );
            })}
          </div>
        </section>
      )}

      {/* My learning: metacognitive feedback and AI use per completed task */}
      {completed.length > 0 && (
        <section aria-labelledby="learning-heading" className="bg-white rounded-xl border border-slate-200 p-5">
          <h2 id="learning-heading" className="text-base font-bold text-navy-900 flex items-center gap-2"><Sparkles className="w-4 h-4 text-blue-600" /> My learning</h2>
          <p className="text-sm text-slate-500 mt-0.5 mb-4">How you approached each task: feedback on your thinking from your instructor, and how you used AI.</p>
          <div className="space-y-3">
            {completed.map(({ task, session }, i) => {
              const a = assessments.get(session!.id);
              return (
                <details key={session!.id} open={i === 0} className="group border border-slate-100 rounded-lg">
                  <summary className="cursor-pointer list-none flex items-center justify-between gap-3 px-4 py-3">
                    <span className="font-semibold text-navy-900 truncate">{task.title}</span>
                    <span className="flex items-center gap-2 shrink-0">
                      <span className={`text-xs font-medium px-2 py-0.5 rounded-full ${a ? 'bg-blue-50 text-blue-700' : 'bg-slate-100 text-slate-500'}`}>{a ? 'Feedback available' : 'Feedback coming soon'}</span>
                      <ChevronRight className="w-4 h-4 text-slate-400 transition-transform group-open:rotate-90" aria-hidden="true" />
                    </span>
                  </summary>
                  <div className="grid md:grid-cols-2 gap-4 px-4 pb-4">
                    <div>
                      <h3 className="text-sm font-semibold text-slate-800 mb-2 flex items-center gap-1.5"><Brain className="w-4 h-4 text-slate-400" /> Feedback on my thinking</h3>
                      {a
                        ? <MetacognitiveFeedback assessment={a} />
                        : <p className="text-sm text-slate-500">Your instructor hasn't published feedback for this task yet.</p>}
                    </div>
                    <div>
                      <h3 className="text-sm font-semibold text-slate-800 mb-2 flex items-center gap-1.5"><Bot className="w-4 h-4 text-slate-400" /> How I used AI</h3>
                      <AiUseCard summary={aiUse.get(session!.id)} aiAllowed={task.ai_allowed !== false} />
                    </div>
                  </div>
                </details>
              );
            })}
          </div>
        </section>
      )}

      {/* PAUSE phase indicator (five-phase framework) */}
      <div className="bg-white rounded-xl border border-slate-200 p-4">
        <div className="text-xs font-medium text-slate-500 mb-3">The PAUSE Framework: Plan → Attempt → Use AI → Scrutinise → Evaluate</div>
        <PhaseProgress currentPhase="completed" completedPhases={new Set()} size="sm" />
      </div>

      {/* Task lists */}
      {tasks.length === 0 && (
        <div className="bg-white rounded-xl border border-slate-200 p-8 text-center">
          <Inbox className="w-8 h-8 text-slate-300 mx-auto mb-3" />
          <p className="text-slate-500 text-sm">No tasks assigned yet. Your instructor will assign programming tasks for you to work through.</p>
        </div>
      )}

      {inProgress.length > 0 && <TaskSection title="Pending — In Progress" tasks={inProgress} getCompletedPhases={getCompletedPhases} />}
      {notStarted.length > 0 && <TaskSection title="Pending — Not Started" tasks={notStarted} getCompletedPhases={getCompletedPhases} showStart locked={surveyStatus.blocking.length > 0} />}
      {completed.length > 0 && <TaskSection title="Completed" tasks={completed} getCompletedPhases={getCompletedPhases} showCompleted assessments={assessments} />}
    </div>
  );
}

function SummaryTile({ icon, label, value }: { icon: React.ReactNode; label: string; value: string }) {
  return (
    <div className="bg-white rounded-xl border border-slate-200 p-4">
      <div className="flex items-center gap-1.5 text-slate-500 mb-1.5">{icon}<span className="text-[10px] uppercase tracking-wide font-medium">{label}</span></div>
      <div className="text-xl font-bold text-navy-900">{value}</div>
    </div>
  );
}

function TaskSection({
  title,
  tasks,
  getCompletedPhases,
  showStart,
  showCompleted,
  assessments,
  locked,
}: {
  title: string;
  tasks: DashboardTask[];
  getCompletedPhases: (s: Session) => Set<PausePhase>;
  showStart?: boolean;
  showCompleted?: boolean;
  assessments?: Map<string, Assessment>;
  /** Not-started tasks cannot be opened yet (a required questionnaire is pending). */
  locked?: boolean;
}) {
  return (
    <div className="mb-2">
      <h2 className="text-sm font-semibold text-navy-900 mb-3">{title}</h2>
      <div className="space-y-2">
        {tasks.map(({ task, session }) => {
          const isLocked = Boolean(locked && !session);
          const Card = ({ children }: { children: React.ReactNode }) => isLocked
            ? <div aria-disabled="true" title="Complete the questionnaire first" className="block bg-white rounded-lg border border-slate-200 p-4 opacity-60 cursor-not-allowed">{children}</div>
            : <Link to={session ? `/task/${session.id}` : `/task/start/${task.id}`} className="block bg-white rounded-lg border border-slate-200 p-4 hover:border-blue-300 hover:shadow-sm transition-all group">{children}</Link>;
          return (
          <Card key={task.id}>
            <div className="flex items-start justify-between gap-4">
              <div className="flex-1 min-w-0">
                <div className="flex items-center gap-2 mb-1">
                  <h3 className="font-semibold text-navy-900 truncate">{task.title}{task.ai_allowed === false && <span className="ml-2 align-middle text-xs font-medium px-2 py-0.5 rounded-full bg-slate-900 text-white">No AI</span>}</h3>
                  <span className="px-1.5 py-0.5 bg-slate-100 text-slate-500 text-[10px] font-medium rounded uppercase tracking-wide">
                    {task.language}
                  </span>
                  <span className="px-1.5 py-0.5 bg-blue-50 text-blue-600 text-[10px] font-medium rounded">
                    {task.difficulty}
                  </span>
                </div>
                <p className="text-sm text-slate-500 line-clamp-2">{task.problem_description}</p>
                {session && !showCompleted && (
                  <div className="mt-3">
                    <PhaseProgress currentPhase={session.current_phase} completedPhases={getCompletedPhases(session)} size="sm" />
                    <div className="text-xs text-slate-400 mt-1.5">
                      Current phase: <span className="font-medium text-slate-600">{PHASE_LABELS[session.current_phase]}</span>
                    </div>
                  </div>
                )}
                {showCompleted && session && (
                  <div className="mt-2 flex items-center gap-1.5 text-xs text-emerald-600 font-medium">
                    <CheckCircle2 className="w-3.5 h-3.5" /> Completed
                    {assessments?.get(session.id) && (
                      <Link to={`/task/${session.id}/results`} className="ml-2 flex items-center gap-1.5 text-xs font-medium bg-blue-700 text-white px-2.5 py-1 rounded-md hover:bg-blue-800">
                        <ClipboardCheck className="w-3.5 h-3.5" /> Results: {assessments.get(session.id)!.approved_mark ?? '—'}/100
                      </Link>
                    )}
                  </div>
                )}
              </div>
              <div className="flex items-center gap-1 shrink-0">
                {showStart && (isLocked
                  ? <span className="flex items-center gap-1 text-xs text-slate-500"><Lock className="w-3.5 h-3.5" /> Questionnaire first</span>
                  : <span className="flex items-center gap-1 text-xs text-slate-500 group-hover:text-blue-700">
                    <Play className="w-3.5 h-3.5" /> Start
                  </span>
                )}
                <ChevronRight className="w-4 h-4 text-slate-300 group-hover:text-blue-500" />
              </div>
            </div>
          </Card>
          );
        })}
      </div>
    </div>
  );
}
