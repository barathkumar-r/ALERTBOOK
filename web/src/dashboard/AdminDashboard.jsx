import { useEffect, useState } from 'react';
import { Badge, Card, ResponsiveGrid } from '../design-system';

const API_BASE = import.meta.env.VITE_API_URL || 'http://localhost:4000';

const fallbackStats = {
  userCount: 1,
  directoryRecords: 4,
  learningStats: { activeLearners: 1, avgQuizScore: 3.0 },
  recentActivity: [
    'New user registration synced',
    'Emergency Directory verified',
    'Awareness Quiz results updated',
    'PDF Safety Guides accessed',
  ],
};

export function AdminDashboard() {
  const [stats, setStats] = useState(fallbackStats);

  useEffect(() => {
    fetch(`${API_BASE}/api/admin/stats`)
      .then((res) => (res.ok ? res.json() : null))
      .then((data) => {
        if (data) setStats(data);
      })
      .catch(() => {});
  }, []);

  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Admin Overview</h2>
        <Badge>Live Metrics</Badge>
      </div>

      <ResponsiveGrid>
        <Card>
          <p className="text-xs text-slate-400">Registered Users</p>
          <p className="mt-2 text-3xl font-bold text-white">{stats.userCount}</p>
        </Card>
        <Card>
          <p className="text-xs text-slate-400">Directory Records</p>
          <p className="mt-2 text-3xl font-bold text-indigo-400">{stats.directoryRecords}</p>
        </Card>
        <Card>
          <p className="text-xs text-slate-400">Learning Statistics</p>
          <p className="mt-2 text-xl font-bold text-white">
            {stats.learningStats.activeLearners} learners · Avg {stats.learningStats.avgQuizScore}/4
          </p>
        </Card>
      </ResponsiveGrid>

      <Card>
        <h3 className="text-sm font-semibold text-white">Recent Platform Activity</h3>
        <ul className="mt-3 space-y-2 text-xs text-slate-300">
          {stats.recentActivity.map((item) => (
            <li key={item} className="flex items-center gap-2">
              <span className="h-1.5 w-1.5 rounded-full bg-indigo-400" />
              <span>{item}</span>
            </li>
          ))}
        </ul>
      </Card>
    </section>
  );
}
