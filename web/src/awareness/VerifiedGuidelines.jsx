import { Badge, Card, ResponsiveGrid } from '../design-system';

const guidelines = [
  {
    agency: 'FEMA / Ready.gov',
    topic: 'Emergency Preparedness & Evacuation',
    guidance:
      'Build a 72-hour emergency kit, establish a family communication plan, and follow local evacuation orders immediately.',
    url: 'https://www.ready.gov',
  },
  {
    agency: 'NOAA / National Weather Service',
    topic: 'Severe Weather & Cyclone Alerts',
    guidance:
      'Monitor official watches and warnings, shelter in an interior room during high winds, and avoid flooded roadways.',
    url: 'https://www.weather.gov',
  },
  {
    agency: 'CDC Emergency Preparedness',
    topic: 'Health, Water & Sanitation Safety',
    guidance:
      'Use bottled or boiled water after floods, keep a 7-day medication supply, and prevent carbon monoxide exposure.',
    url: 'https://emergency.cdc.gov',
  },
];

export function VerifiedGuidelines() {
  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Verified Official Guidelines</h2>
        <span className="text-xs text-slate-400">Trusted Government Sources</span>
      </div>

      <ResponsiveGrid>
        {guidelines.map((g) => (
          <Card key={g.agency}>
            <Badge>{g.agency}</Badge>
            <h3 className="mt-3 text-base font-semibold text-white">{g.topic}</h3>
            <p className="mt-2 text-xs leading-relaxed text-slate-400">{g.guidance}</p>
            <a
              href={g.url}
              target="_blank"
              rel="noreferrer"
              className="mt-4 inline-block text-xs font-semibold text-indigo-400 hover:text-indigo-300"
            >
              Read official guidance →
            </a>
          </Card>
        ))}
      </ResponsiveGrid>
    </section>
  );
}
