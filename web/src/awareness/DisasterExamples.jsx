import { useState } from 'react';
import { Badge, Card, ResponsiveGrid } from '../design-system';

const scenarios = [
  {
    id: 'flash-flood',
    title: 'Riverbank Flash Flood',
    type: 'Floods',
    situation:
      'Heavy overnight rain causes water to rise rapidly near a residential street while power flickers.',
    response:
      'Move family and go-bag to the second floor or higher ground, unplug main electronics if safe, and send an Alterbook Check-In.',
  },
  {
    id: 'office-quake',
    title: 'Midday Tremor Indoors',
    type: 'Earthquakes',
    situation:
      'A 5.8 magnitude tremor shakes a multi-story building; ceiling tiles and books begin falling.',
    response:
      'Drop under a sturdy desk, cover your head and neck, hold on until shaking stops, then use stairs—never elevators—to exit.',
  },
  {
    id: 'coastal-cyclone',
    title: 'Coastal Storm Surge',
    type: 'Cyclones',
    situation:
      'Authorities issue a cyclone warning with 110 km/h winds expected within 4 hours.',
    response:
      'Bring loose patio items inside, charge power banks, fill clean water containers, and shelter in an interior windowless room.',
  },
];

export function DisasterExamples() {
  const [revealed, setRevealed] = useState({});

  const toggleReveal = (id) => {
    setRevealed((prev) => ({ ...prev, [id]: !prev[id] }));
  };

  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Fictional Emergency Scenarios</h2>
        <span className="text-xs text-slate-400">Practice Safe Responses</span>
      </div>

      <ResponsiveGrid>
        {scenarios.map((s) => (
          <Card key={s.id}>
            <Badge>{s.type}</Badge>
            <h3 className="mt-3 text-base font-semibold text-white">{s.title}</h3>
            <p className="mt-2 text-xs leading-relaxed text-slate-400">{s.situation}</p>
            <button
              type="button"
              onClick={() => toggleReveal(s.id)}
              className="mt-4 text-xs font-semibold text-indigo-400 hover:text-indigo-300 cursor-pointer"
            >
              {revealed[s.id] ? 'Hide Safe Response' : 'View Safe Response'}
            </button>
            {revealed[s.id] && (
              <div className="mt-3 rounded-xl border border-indigo-500/30 bg-indigo-500/10 p-3 text-xs leading-relaxed text-indigo-200">
                {s.response}
              </div>
            )}
          </Card>
        ))}
      </ResponsiveGrid>
    </section>
  );
}
