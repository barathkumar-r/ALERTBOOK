import { Badge, Card, ResponsiveGrid } from '../design-system';

const reportingSteps = [
  {
    authority: '911 · Police / Fire / Medical',
    when: 'Life-threatening emergencies, active fires, or crimes in progress.',
    howToReport:
      'State your exact location first, describe the emergency clearly, and stay on the line until the dispatcher tells you to hang up.',
  },
  {
    authority: '311 / Local Municipal Hotline',
    when: 'Downed trees, blocked roads, power outages, or non-urgent hazards.',
    howToReport:
      'Provide the nearest street intersection, hazard type, and whether power lines or water mains are affected.',
  },
  {
    authority: 'Poison Control / Utility Emergency',
    when: 'Chemical exposure, gas leaks, or downed electrical lines.',
    howToReport:
      'Move to a safe distance first, then call the specialized hotline with the substance name or utility pole/meter location.',
  },
];

export function ReportingGuide() {
  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Emergency Reporting Guide</h2>
        <span className="text-xs text-slate-400">Reaching the Right Authorities</span>
      </div>

      <ResponsiveGrid>
        {reportingSteps.map((item) => (
          <Card key={item.authority}>
            <Badge>{item.authority}</Badge>
            <h3 className="mt-3 text-sm font-semibold text-white">When to Call</h3>
            <p className="mt-1 text-xs text-slate-400">{item.when}</p>
            <h4 className="mt-3 text-sm font-semibold text-indigo-300">What to Share</h4>
            <p className="mt-1 text-xs leading-relaxed text-slate-300">{item.howToReport}</p>
          </Card>
        ))}
      </ResponsiveGrid>
    </section>
  );
}
