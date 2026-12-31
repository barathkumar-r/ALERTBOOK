import { useState } from 'react';
import { Badge, Card, ResponsiveGrid } from '../design-system';

const libraryItems = [
  {
    type: 'Article',
    title: 'Understanding Flash Flood Warnings vs. Watches',
    summary: 'Learn the key difference between a flood watch (be prepared) and a warning (take action now).',
    readTime: '3 min read',
  },
  {
    type: 'Guide',
    title: 'How to Build a Family Communication Plan',
    summary: 'Step-by-step template for out-of-area contacts, meeting points, and school pickup plans.',
    readTime: '5 min read',
  },
  {
    type: 'Resource',
    title: 'Community First-Aid & CPR Quick Reference',
    summary: 'Essential hands-only CPR steps and bleeding control basics for bystanders.',
    readTime: '4 min read',
  },
  {
    type: 'Article',
    title: 'Wildfire Smoke & Indoor Air Quality',
    summary: 'Practical ways to create a clean-air room and choose the right N95 respirator.',
    readTime: '4 min read',
  },
];

const types = ['All', 'Article', 'Guide', 'Resource'];

export function LearningLibrary() {
  const [query, setQuery] = useState('');
  const [selectedType, setSelectedType] = useState('All');

  const filtered = libraryItems.filter((item) => {
    const matchesQuery =
      item.title.toLowerCase().includes(query.toLowerCase()) ||
      item.summary.toLowerCase().includes(query.toLowerCase());
    const matchesType = selectedType === 'All' || item.type === selectedType;
    return matchesQuery && matchesType;
  });

  return (
    <section className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h2 className="text-lg font-bold text-white">Learning Library</h2>
        <input
          type="search"
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="Search articles & guides..."
          className="w-full rounded-xl border border-slate-700 bg-slate-900 px-3.5 py-2 text-xs text-white focus:border-indigo-500 focus:outline-none sm:w-64"
        />
      </div>

      <div className="flex flex-wrap gap-2">
        {types.map((t) => (
          <button
            key={t}
            type="button"
            onClick={() => setSelectedType(t)}
            className={`rounded-lg px-3 py-1.5 text-xs font-medium transition-colors cursor-pointer ${
              selectedType === t
                ? 'bg-indigo-600 text-white'
                : 'border border-slate-700 bg-slate-900 text-slate-300 hover:bg-slate-800'
            }`}
          >
            {t}
          </button>
        ))}
      </div>

      <ResponsiveGrid>
        {filtered.map((item) => (
          <Card key={item.title}>
            <div className="flex items-center justify-between">
              <Badge>{item.type}</Badge>
              <span className="text-xs text-slate-500">{item.readTime}</span>
            </div>
            <h3 className="mt-3 text-base font-semibold text-white">{item.title}</h3>
            <p className="mt-2 text-xs leading-relaxed text-slate-400">{item.summary}</p>
          </Card>
        ))}
      </ResponsiveGrid>
    </section>
  );
}
