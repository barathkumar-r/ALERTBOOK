import { useState } from 'react';
import { Badge, Button, Card, ResponsiveGrid } from '../design-system';

const initialDirectory = [
  { id: '1', name: 'Emergency Services', number: '911', category: 'Medical & Police', verified: true, saved: true },
  { id: '2', name: 'Crisis Support Line', number: '988', category: 'Mental Health', verified: true, saved: true },
  { id: '3', name: 'Poison Control', number: '1-800-222-1222', category: 'Medical & Police', verified: true, saved: false },
  { id: '4', name: 'Local Disaster Relief', number: '+1 (555) 019-2040', category: 'Disaster Relief', verified: true, saved: false },
];

const categories = ['All', 'Saved', 'Medical & Police', 'Mental Health', 'Disaster Relief'];

export function EmergencyDirectory() {
  const [contacts, setContacts] = useState(initialDirectory);
  const [query, setQuery] = useState('');
  const [category, setCategory] = useState('All');
  const [newName, setNewName] = useState('');
  const [newNumber, setNewNumber] = useState('');

  const toggleSave = (id) => {
    setContacts((prev) =>
      prev.map((c) => (c.id === id ? { ...c, saved: !c.saved } : c))
    );
  };

  const handleAddContact = (e) => {
    e.preventDefault();
    if (!newName.trim() || !newNumber.trim()) return;
    setContacts((prev) => [
      {
        id: String(Date.now()),
        name: newName.trim(),
        number: newNumber.trim(),
        category: 'Disaster Relief',
        verified: false,
        saved: true,
      },
      ...prev,
    ]);
    setNewName('');
    setNewNumber('');
  };

  const filtered = contacts.filter((c) => {
    const matchesQuery =
      c.name.toLowerCase().includes(query.toLowerCase()) ||
      c.number.toLowerCase().includes(query.toLowerCase());
    const matchesCategory =
      category === 'All' ||
      (category === 'Saved' ? c.saved : c.category === category);
    return matchesQuery && matchesCategory;
  });

  return (
    <section className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h2 className="text-lg font-bold text-white">Emergency Directory</h2>
        <input
          type="search"
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="Search contacts or numbers..."
          className="w-full rounded-xl border border-slate-700 bg-slate-900 px-3.5 py-2 text-xs text-white focus:border-indigo-500 focus:outline-none sm:w-64"
        />
      </div>

      <div className="flex flex-wrap gap-2">
        {categories.map((cat) => (
          <button
            key={cat}
            type="button"
            onClick={() => setCategory(cat)}
            className={`rounded-lg px-3 py-1.5 text-xs font-medium transition-colors cursor-pointer ${
              category === cat
                ? 'bg-indigo-600 text-white'
                : 'border border-slate-700 bg-slate-900 text-slate-300 hover:bg-slate-800'
            }`}
          >
            {cat}
          </button>
        ))}
      </div>

      <form onSubmit={handleAddContact} className="flex flex-col gap-2 sm:flex-row">
        <input
          type="text"
          value={newName}
          onChange={(e) => setNewName(e.target.value)}
          placeholder="Add custom contact name"
          className="flex-1 rounded-xl border border-slate-700 bg-slate-900 px-3.5 py-2 text-xs text-white focus:border-indigo-500 focus:outline-none"
        />
        <input
          type="text"
          value={newNumber}
          onChange={(e) => setNewNumber(e.target.value)}
          placeholder="Phone number"
          className="flex-1 rounded-xl border border-slate-700 bg-slate-900 px-3.5 py-2 text-xs text-white focus:border-indigo-500 focus:outline-none"
        />
        <Button type="submit" size="sm">
          Save Contact
        </Button>
      </form>

      <ResponsiveGrid>
        {filtered.map((contact) => (
          <Card key={contact.id}>
            <div className="flex items-center justify-between gap-2">
              <Badge>{contact.verified ? 'Verified' : 'Personal'}</Badge>
              <button
                type="button"
                onClick={() => toggleSave(contact.id)}
                className="text-xs font-semibold text-indigo-300 hover:text-white cursor-pointer"
              >
                {contact.saved ? '★ Saved' : '☆ Save'}
              </button>
            </div>
            <h3 className="mt-3 text-base font-semibold text-white">{contact.name}</h3>
            <p className="mt-1 text-xs text-slate-400">{contact.category}</p>
            <p className="mt-3 text-lg font-bold text-indigo-400">{contact.number}</p>
          </Card>
        ))}
      </ResponsiveGrid>
    </section>
  );
}
