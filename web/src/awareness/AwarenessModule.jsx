import { Badge, Card, ResponsiveGrid } from '../design-system';

const awarenessModules = [
  {
    category: 'Disaster Management',
    title: 'Respond & Recover Together',
    points: [
      'Follow official local alerts and evacuation routes immediately.',
      'Use Alterbook Check-In to let your trusted circle know your status.',
      'Conserve device battery and keep offline emergency numbers handy.',
    ],
  },
  {
    category: 'Preparedness',
    title: '72-Hour Readiness Kit',
    points: [
      'Store at least 3 days of water, non-perishable food, and essential medications.',
      'Keep a flashlight, power bank, first-aid kit, and copies of key documents.',
      'Agree on a family or circle meeting point before an emergency occurs.',
    ],
  },
  {
    category: 'Community Safety',
    title: 'Look Out for Neighbors',
    points: [
      'Check on elderly, disabled, or isolated neighbors during severe weather.',
      'Share verified updates only—avoid spreading unconfirmed rumors.',
      'Report hazards, downed lines, or blocked roads to local authorities.',
    ],
  },
];

export function AwarenessModule() {
  return (
    <section>
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Awareness &amp; Preparedness</h2>
        <span className="text-xs text-slate-400">Community Safety Guide</span>
      </div>
      <ResponsiveGrid className="mt-4">
        {awarenessModules.map((mod) => (
          <Card key={mod.category}>
            <Badge>{mod.category}</Badge>
            <h3 className="mt-3 text-base font-semibold text-white">{mod.title}</h3>
            <ul className="mt-3 space-y-2 text-xs leading-relaxed text-slate-400">
              {mod.points.map((point) => (
                <li key={point} className="flex gap-2">
                  <span className="text-indigo-400">•</span>
                  <span>{point}</span>
                </li>
              ))}
            </ul>
          </Card>
        ))}
      </ResponsiveGrid>
    </section>
  );
}
