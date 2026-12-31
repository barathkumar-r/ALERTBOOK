import { useState } from 'react';
import { Badge, Card, ResponsiveGrid } from '../design-system';

const lessons = [
  {
    hazard: 'Floods',
    signs: 'Rising water levels, flash flood warnings, clogged drainage.',
    action: 'Move to higher ground immediately. Never walk or drive through floodwater.',
  },
  {
    hazard: 'Earthquakes',
    signs: 'Sudden ground shaking, rumbling, swaying fixtures.',
    action: 'Drop, Cover, and Hold On under sturdy furniture away from windows.',
  },
  {
    hazard: 'Cyclones',
    signs: 'Severe wind advisories, rapid pressure drop, storm surge alerts.',
    action: 'Secure loose outdoor items, board windows, and shelter in an interior room.',
  },
  {
    hazard: 'Fires',
    signs: 'Smoke, heat, fire alarms, or electrical burning odor.',
    action: 'Stay low under smoke, use stairs (never elevators), and evacuate to a safe zone.',
  },
  {
    hazard: 'Other Hazards',
    signs: 'Landslides, chemical spills, heatwaves, or downed power lines.',
    action: 'Follow local authority advisories, stay clear of hazard zones, and check in.',
  },
];

export function DisasterLessons() {
  const [selectedHazard, setSelectedHazard] = useState(lessons[0].hazard);
  const active = lessons.find((l) => l.hazard === selectedHazard) || lessons[0];

  return (
    <section>
      <div className="flex flex-wrap items-center justify-between gap-2">
        <h2 className="text-lg font-bold text-white">Disaster Identification Lessons</h2>
        <div className="flex flex-wrap gap-2">
          {lessons.map((l) => (
            <button
              key={l.hazard}
              type="button"
              onClick={() => setSelectedHazard(l.hazard)}
              className={`rounded-lg px-3 py-1.5 text-xs font-medium transition-colors cursor-pointer ${
                selectedHazard === l.hazard
                  ? 'bg-indigo-600 text-white'
                  : 'border border-slate-700 bg-slate-900 text-slate-300 hover:bg-slate-800'
              }`}
            >
              {l.hazard}
            </button>
          ))}
        </div>
      </div>

      <Card className="mt-4">
        <Badge>{active.hazard}</Badge>
        <h3 className="mt-3 text-base font-semibold text-white">Warning Signs</h3>
        <p className="mt-1 text-sm text-slate-400">{active.signs}</p>
        <h4 className="mt-4 text-sm font-semibold text-indigo-300">Immediate Action</h4>
        <p className="mt-1 text-sm text-slate-300">{active.action}</p>
      </Card>
    </section>
  );
}
