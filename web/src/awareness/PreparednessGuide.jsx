import { useState } from 'react';
import { Badge, Card, ResponsiveGrid } from '../design-system';

const guideSteps = [
  {
    phase: '1. Family & Circle Plan',
    title: 'Establish Communication & Meeting Points',
    items: [
      'Choose two meeting spots: one near home and one outside your neighborhood.',
      'Designate an out-of-area contact everyone can message if local lines are busy.',
      'Save verified emergency numbers in your Alterbook Emergency Directory.',
    ],
  },
  {
    phase: '2. Go-Bag & Supplies',
    title: 'Pack Essential 72-Hour Supplies',
    items: [
      'Water (1 gallon per person per day), non-perishable food, and manual can opener.',
      'First-aid kit, prescription medications, flashlight, and backup power bank.',
      'Copies of IDs, insurance, and cash in a waterproof pouch.',
    ],
  },
  {
    phase: '3. Home Readiness',
    title: 'Secure Your Living Space',
    items: [
      'Learn how to shut off gas, water, and main electrical breakers safely.',
      'Anchor heavy shelves, water heaters, and appliances to wall studs.',
      'Test smoke and carbon monoxide alarms monthly.',
    ],
  },
];

export function PreparednessGuide() {
  const [checked, setChecked] = useState({});

  const toggleItem = (item) => {
    setChecked((prev) => ({ ...prev, [item]: !prev[item] }));
  };

  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Safety Planning &amp; Preparedness Guide</h2>
        <span className="text-xs text-slate-400">Before a Disaster</span>
      </div>

      <ResponsiveGrid>
        {guideSteps.map((step) => (
          <Card key={step.phase}>
            <Badge>{step.phase}</Badge>
            <h3 className="mt-3 text-base font-semibold text-white">{step.title}</h3>
            <ul className="mt-3 space-y-2.5">
              {step.items.map((item) => (
                <li key={item}>
                  <label className="flex items-start gap-2.5 text-xs leading-relaxed text-slate-300 cursor-pointer">
                    <input
                      type="checkbox"
                      checked={Boolean(checked[item])}
                      onChange={() => toggleItem(item)}
                      className="mt-0.5 h-3.5 w-3.5 rounded border-slate-600 bg-slate-950 text-indigo-500"
                    />
                    <span className={checked[item] ? 'line-through text-slate-500' : ''}>
                      {item}
                    </span>
                  </label>
                </li>
              ))}
            </ul>
          </Card>
        ))}
      </ResponsiveGrid>
    </section>
  );
}
