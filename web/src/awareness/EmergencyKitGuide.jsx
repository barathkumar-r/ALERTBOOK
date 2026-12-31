import { Badge, Card, ResponsiveGrid } from '../design-system';

const kitItems = [
  {
    item: 'Clean Water & Food',
    category: 'Sustenance',
    purpose: '1 gallon of water per person per day and 3 days of non-perishable food.',
  },
  {
    item: 'First-Aid Kit & Medications',
    category: 'Medical',
    purpose: 'Bandages, antiseptic wipes, pain relievers, and a 7-day supply of prescriptions.',
  },
  {
    item: 'Flashlight & Power Bank',
    category: 'Power & Light',
    purpose: 'Safe illumination during outages and backup charging for emergency communication.',
  },
  {
    item: 'Whistle & Multi-Tool',
    category: 'Signaling & Utility',
    purpose: 'Signal rescuers if trapped and shut off utilities or open supplies.',
  },
  {
    item: 'Documents & Cash',
    category: 'Records',
    purpose: 'Waterproof copies of IDs, insurance policies, and small bills when ATMs are down.',
  },
];

export function EmergencyKitGuide() {
  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Emergency Kit Guide</h2>
        <span className="text-xs text-slate-400">Essential Items &amp; Purposes</span>
      </div>

      <ResponsiveGrid>
        {kitItems.map((entry) => (
          <Card key={entry.item}>
            <Badge>{entry.category}</Badge>
            <h3 className="mt-3 text-base font-semibold text-white">{entry.item}</h3>
            <p className="mt-2 text-xs leading-relaxed text-slate-400">{entry.purpose}</p>
          </Card>
        ))}
      </ResponsiveGrid>
    </section>
  );
}
