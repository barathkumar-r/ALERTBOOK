import { useEffect, useState } from 'react';
import { Badge, Button, Card, ResponsiveGrid } from '../design-system';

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

const tabs = ['Users', 'Contacts', 'Lessons', 'Quizzes'];

export function AdminDashboard() {
  const [stats, setStats] = useState(fallbackStats);
  const [activeTab, setActiveTab] = useState('Users');
  const [users, setUsers] = useState([{ id: 1, username: 'admin', email: 'admin@alterbook.app' }]);
  const [contacts, setContacts] = useState(['911 · Emergency Services', '988 · Crisis Support']);
  const [lessons, setLessons] = useState(['Floods Identification', 'Earthquakes Identification']);
  const [quizzes, setQuizzes] = useState(['Earthquake Drop/Cover/Hold', '72-Hour Water Storage']);
  const [newItem, setNewItem] = useState('');

  useEffect(() => {
    fetch(`${API_BASE}/api/admin/stats`)
      .then((res) => (res.ok ? res.json() : null))
      .then((data) => {
        if (data) setStats(data);
      })
      .catch(() => {});

    const token = localStorage.getItem('alterbook_token');
    if (!token) return;
    fetch(`${API_BASE}/api/admin/users`, {
      headers: { Authorization: `Bearer ${token}` },
    })
      .then((res) => (res.ok ? res.json() : null))
      .then((data) => {
        if (data?.users?.length) setUsers(data.users);
      })
      .catch(() => {});
  }, []);

  const handleAdd = (e) => {
    e.preventDefault();
    if (!newItem.trim()) return;
    if (activeTab === 'Contacts') setContacts((prev) => [newItem.trim(), ...prev]);
    if (activeTab === 'Lessons') setLessons((prev) => [newItem.trim(), ...prev]);
    if (activeTab === 'Quizzes') setQuizzes((prev) => [newItem.trim(), ...prev]);
    setNewItem('');
  };

  const handleDeleteUser = async (id) => {
    setUsers((prev) => prev.filter((u) => u.id !== id));
    const token = localStorage.getItem('alterbook_token');
    if (!token) return;
    fetch(`${API_BASE}/api/admin/users/${id}`, {
      method: 'DELETE',
      headers: { Authorization: `Bearer ${token}` },
    }).catch(() => {});
  };

  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Admin Overview &amp; Management</h2>
        <Badge>Authorized Admin</Badge>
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

      <Card className="space-y-4">
        <div className="flex flex-wrap gap-2">
          {tabs.map((tab) => (
            <button
              key={tab}
              type="button"
              onClick={() => setActiveTab(tab)}
              className={`rounded-lg px-3 py-1.5 text-xs font-medium transition-colors cursor-pointer ${
                activeTab === tab
                  ? 'bg-indigo-600 text-white'
                  : 'border border-slate-700 bg-slate-950 text-slate-300 hover:bg-slate-800'
              }`}
            >
              Manage {tab}
            </button>
          ))}
        </div>

        {activeTab !== 'Users' && (
          <form onSubmit={handleAdd} className="flex gap-2">
            <input
              type="text"
              value={newItem}
              onChange={(e) => setNewItem(e.target.value)}
              placeholder={`Add new ${activeTab.slice(0, -1).toLowerCase()}...`}
              className="flex-1 rounded-xl border border-slate-700 bg-slate-950 px-3.5 py-2 text-xs text-white focus:border-indigo-500 focus:outline-none"
            />
            <Button type="submit" size="sm">
              Add
            </Button>
          </form>
        )}

        <div className="space-y-2 text-xs">
          {activeTab === 'Users' &&
            users.map((u) => (
              <div
                key={u.id}
                className="flex items-center justify-between rounded-xl border border-slate-800 bg-slate-950 px-3.5 py-2.5"
              >
                <span className="text-slate-200">
                  @{u.username} · {u.email}
                </span>
                <button
                  type="button"
                  onClick={() => handleDeleteUser(u.id)}
                  className="text-red-400 hover:text-red-300 cursor-pointer"
                >
                  Remove
                </button>
              </div>
            ))}

          {activeTab === 'Contacts' &&
            contacts.map((c) => (
              <div
                key={c}
                className="flex items-center justify-between rounded-xl border border-slate-800 bg-slate-950 px-3.5 py-2.5"
              >
                <span className="text-slate-200">{c}</span>
                <button
                  type="button"
                  onClick={() => setContacts((prev) => prev.filter((item) => item !== c))}
                  className="text-red-400 hover:text-red-300 cursor-pointer"
                >
                  Delete
                </button>
              </div>
            ))}

          {activeTab === 'Lessons' &&
            lessons.map((l) => (
              <div
                key={l}
                className="flex items-center justify-between rounded-xl border border-slate-800 bg-slate-950 px-3.5 py-2.5"
              >
                <span className="text-slate-200">{l}</span>
                <button
                  type="button"
                  onClick={() => setLessons((prev) => prev.filter((item) => item !== l))}
                  className="text-red-400 hover:text-red-300 cursor-pointer"
                >
                  Delete
                </button>
              </div>
            ))}

          {activeTab === 'Quizzes' &&
            quizzes.map((q) => (
              <div
                key={q}
                className="flex items-center justify-between rounded-xl border border-slate-800 bg-slate-950 px-3.5 py-2.5"
              >
                <span className="text-slate-200">{q}</span>
                <button
                  type="button"
                  onClick={() => setQuizzes((prev) => prev.filter((item) => item !== q))}
                  className="text-red-400 hover:text-red-300 cursor-pointer"
                >
                  Delete
                </button>
              </div>
            ))}
        </div>
      </Card>
    </section>
  );
}
