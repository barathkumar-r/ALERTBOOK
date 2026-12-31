import { useState } from 'react';
import { Badge, Card } from '../design-system';

const guides = {
  'Medical Emergency': [
    'Check the scene for safety before approaching.',
    'Call 911 (or local emergency number) and state your exact location.',
    'If trained, begin CPR or apply direct pressure to severe bleeding.',
    'Stay on the line with dispatch until help arrives.',
  ],
  'Power Outage': [
    'Use flashlights instead of candles to prevent fire hazards.',
    'Unplug sensitive electronics and keep refrigerator doors closed.',
    'Use a battery-powered radio or Alterbook for official updates.',
  ],
  'Gas Leak': [
    'Do not flip light switches, use matches, or operate appliances.',
    'Evacuate everyone immediately and leave doors open.',
    'Call emergency services and your utility provider from a safe distance.',
  ],
};

const emergencyNames = Object.keys(guides);

export function ResponseGuide() {
  const [selected, setSelected] = useState(emergencyNames[0]);
  const steps = guides[selected];

  return (
    <section className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <h2 className="text-lg font-bold text-white">Step-by-Step Response Guide</h2>
        <div className="flex flex-wrap gap-2">
          {emergencyNames.map((name) => (
            <button
              key={name}
              type="button"
              onClick={() => setSelected(name)}
              className={`rounded-lg px-3 py-1.5 text-xs font-medium transition-colors cursor-pointer ${
                selected === name
                  ? 'bg-indigo-600 text-white'
                  : 'border border-slate-700 bg-slate-900 text-slate-300 hover:bg-slate-800'
              }`}
            >
              {name}
            </button>
          ))}
        </div>
      </div>

      <Card>
        <Badge>{selected}</Badge>
        <ol className="mt-4 space-y-3">
          {steps.map((step, idx) => (
            <li key={step} className="flex items-start gap-3 text-sm text-slate-300">
              <span className="flex h-6 w-6 shrink-0 items-center justify-center rounded-full bg-indigo-600/20 text-xs font-bold text-indigo-300">
                {idx + 1}
              </span>
              <span>{step}</span>
            </li>
          ))}
        </ol>
      </Card>
    </section>
  );
}
