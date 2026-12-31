import { Badge, Card, ResponsiveGrid } from '../design-system';

const helpResources = [
  {
    category: 'Verified Number',
    title: 'National Emergency Line',
    contact: '911',
    description: 'Immediate dispatch for police, fire, and emergency medical services.',
  },
  {
    category: 'Verified Number',
    title: 'Suicide & Crisis Lifeline',
    contact: '988',
    description: 'Free, confidential 24/7 support for people in distress or crisis.',
  },
  {
    category: 'Verified Number',
    title: 'Poison Control Center',
    contact: '1-800-222-1222',
    description: '24/7 expert guidance for poisoning and chemical exposure emergencies.',
  },
  {
    category: 'Official Resource',
    title: 'FEMA Disaster Assistance',
    contact: '1-800-621-3362 · DisasterAssistance.gov',
    description: 'Federal disaster relief, shelter locator, and recovery applications.',
  },
  {
    category: 'Official Resource',
    title: 'American Red Cross',
    contact: '1-800-733-2767 · redcross.org',
    description: 'Emergency shelter, family reunification, and disaster relief support.',
  },
  {
    category: 'Official Resource',
    title: 'SAMHSA Disaster Distress',
    contact: '1-800-985-5990',
    description: '24/7 crisis counseling for people experiencing emotional distress after disasters.',
  },
];

export function HelpCenter() {
  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Help Center</h2>
        <span className="text-xs text-slate-400">Verified Numbers &amp; Official Support</span>
      </div>

      <ResponsiveGrid>
        {helpResources.map((res) => (
          <Card key={res.title}>
            <Badge>{res.category}</Badge>
            <h3 className="mt-3 text-base font-semibold text-white">{res.title}</h3>
            <p className="mt-2 text-sm font-bold text-indigo-400">{res.contact}</p>
            <p className="mt-2 text-xs leading-relaxed text-slate-400">{res.description}</p>
          </Card>
        ))}
      </ResponsiveGrid>
    </section>
  );
}
