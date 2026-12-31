import { useEffect, useState } from 'react';
import { Badge, Button, Card } from '../design-system';

const API_BASE = import.meta.env.VITE_API_URL || 'http://localhost:4000';

const allLessons = [
  'Floods Identification',
  'Earthquakes Identification',
  'Cyclones Identification',
  'Fires Identification',
  '72-Hour Preparedness Plan',
];

export function ProgressTracker() {
  const [completed, setCompleted] = useState([]);
  const [quizScore, setQuizScore] = useState(0);
  const [syncStatus, setSyncStatus] = useState('Local');

  useEffect(() => {
    const token = localStorage.getItem('alterbook_token');
    if (!token) return;

    fetch(`${API_BASE}/api/progress`, {
      headers: { Authorization: `Bearer ${token}` },
    })
      .then((res) => (res.ok ? res.json() : null))
      .then((data) => {
        if (data) {
          setCompleted(data.completedLessons || []);
          setQuizScore(data.quizScore || 0);
          setSyncStatus('Synced');
        }
      })
      .catch(() => {});
  }, []);

  const syncProgress = async (nextCompleted, nextScore) => {
    const token = localStorage.getItem('alterbook_token');
    if (!token) return;
    setSyncStatus('Syncing...');
    try {
      const res = await fetch(`${API_BASE}/api/progress`, {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
          Authorization: `Bearer ${token}`,
        },
        body: JSON.stringify({
          completedLessons: nextCompleted,
          quizScore: nextScore,
          quizTotal: 4,
        }),
      });
      setSyncStatus(res.ok ? 'Synced' : 'Local');
    } catch {
      setSyncStatus('Local');
    }
  };

  const toggleLesson = (lesson) => {
    const next = completed.includes(lesson)
      ? completed.filter((l) => l !== lesson)
      : [...completed, lesson];
    setCompleted(next);
    syncProgress(next, quizScore);
  };

  const percent = Math.round((completed.length / allLessons.length) * 100);

  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Learning Progress</h2>
        <Badge>{syncStatus}</Badge>
      </div>

      <Card className="space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-2 text-xs text-slate-300">
          <span>
            Completed Lessons: <strong>{completed.length}/{allLessons.length}</strong> ({percent}%)
          </span>
          <span>
            Latest Quiz Score: <strong>{quizScore}/4</strong>
          </span>
        </div>

        <div className="h-2 w-full overflow-hidden rounded-full bg-slate-800">
          <div
            className="h-full bg-indigo-500 transition-all duration-300"
            style={{ width: `${percent}%` }}
          />
        </div>

        <div className="grid gap-2 sm:grid-cols-2">
          {allLessons.map((lesson) => {
            const done = completed.includes(lesson);
            return (
              <button
                key={lesson}
                type="button"
                onClick={() => toggleLesson(lesson)}
                className={`flex items-center justify-between rounded-xl border px-3.5 py-2.5 text-left text-xs transition-colors cursor-pointer ${
                  done
                    ? 'border-emerald-500/40 bg-emerald-500/10 text-emerald-200'
                    : 'border-slate-800 bg-slate-950 text-slate-300 hover:border-slate-700'
                }`}
              >
                <span>{lesson}</span>
                <span>{done ? '✓' : '○'}</span>
              </button>
            );
          })}
        </div>
      </Card>
    </section>
  );
}
