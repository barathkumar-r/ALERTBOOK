import { useState } from 'react';
import { Badge, Card, ResponsiveGrid } from '../design-system';

const safetyData = {
  Floods: {
    before: 'Clear drains, elevate valuables, and prepare sandbags or barriers.',
    during: 'Move to higher ground. Never walk, swim, or drive through floodwaters.',
    after: 'Avoid downed power lines, boil water if advised, and document damage.',
  },
  Earthquakes: {
    before: 'Anchor heavy furniture and identify safe spots under sturdy tables.',
    during: 'Drop, Cover, and Hold On. Stay indoors away from glass and exterior walls.',
    after: 'Expect aftershocks, check for gas leaks, and use text/Alterbook to check in.',
  },
  Cyclones: {
    before: 'Trim trees, secure outdoor items, and stock 72-hour emergency supplies.',
    during: 'Stay in an interior room away from windows; monitor official weather updates.',
    after: 'Wait for official all-clear, avoid flooded roads, and watch for fallen debris.',
  },
  Fires: {
    before: 'Test smoke alarms, plan two escape routes, and keep extinguishers accessible.',
    during: 'Stay low under smoke, feel doors before opening, and use stairs to evacuate.',
    after: 'Do not re-enter until fire officials clear the building; seek medical care for smoke.',
  },
};

const disasterTypes = Object.keys(safetyData);

export function SafetyInstructions() {
  const [selected, setSelected] = useState(disasterTypes[0]);
  const current = safetyData[selected];

  return (
    <section className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <h2 className="text-lg font-bold text-white">Safety Instructions (Before · During · After)</h2>
        <div className="flex flex-wrap gap-2">
          {disasterTypes.map((type) => (
            <button
              key={type}
              type="button"
              onClick={() => setSelected(type)}
              className={`rounded-lg px-3 py-1.5 text-xs font-medium transition-colors cursor-pointer ${
                selected === type
                  ? 'bg-indigo-600 text-white'
                  : 'border border-slate-700 bg-slate-900 text-slate-300 hover:bg-slate-800'
              }`}
            >
              {type}
            </button>
          ))}
        </div>
      </div>

      <ResponsiveGrid>
        <Card>
          <Badge>Before</Badge>
          <h3 className="mt-3 text-base font-semibold text-white">Prepare Ahead</h3>
          <p className="mt-2 text-sm text-slate-400">{current.before}</p>
        </Card>
        <Card>
          <Badge>During</Badge>
          <h3 className="mt-3 text-base font-semibold text-white">Stay Safe</h3>
          <p className="mt-2 text-sm text-slate-400">{current.during}</p>
        </Card>
        <Card>
          <Badge>After</Badge>
          <h3 className="mt-3 text-base font-semibold text-white">Recover Safely</h3>
          <p className="mt-2 text-sm text-slate-400">{current.after}</p>
        </Card>
      </ResponsiveGrid>
    </section>
  );
}
