import { useState } from 'react';
import { Badge, Button, Card, ResponsiveGrid } from '../design-system';

const pdfGuides = [
  {
    id: 'kit-checklist',
    title: '72-Hour Emergency Kit Checklist',
    category: 'Preparedness',
    pages: '2 pages · PDF',
    content:
      '72-HOUR EMERGENCY KIT CHECKLIST\n\n1. Water: 1 gallon per person per day (3-day supply).\n2. Food: Non-perishable, ready-to-eat items + manual can opener.\n3. Medical: First-aid kit, 7-day prescriptions, antiseptic wipes.\n4. Power: Flashlight, extra batteries, charged power bank.\n5. Records: Waterproof copies of IDs, insurance, and cash.',
  },
  {
    id: 'family-plan',
    title: 'Family Communication & Evacuation Plan',
    category: 'Safety Plan',
    pages: '3 pages · PDF',
    content:
      'FAMILY COMMUNICATION & EVACUATION PLAN\n\n- Primary Meeting Point: Front yard / neighborhood park.\n- Out-of-Area Contact: Designate one trusted person outside your city.\n- Emergency Numbers: 911 (Emergency), 988 (Crisis), 1-800-222-1222 (Poison Control).\n- Evacuation: Grab go-bag, shut off utilities if instructed, and check in on Alterbook.',
  },
  {
    id: 'hazard-guide',
    title: 'Flood, Earthquake & Fire Quick Guide',
    category: 'Safety Guide',
    pages: '4 pages · PDF',
    content:
      'HAZARD QUICK REFERENCE GUIDE\n\nFLOODS: Move to higher ground. Never walk or drive through floodwater.\nEARTHQUAKES: Drop, Cover, and Hold On under sturdy furniture.\nFIRES: Stay low under smoke, use stairs, and evacuate immediately.',
  },
];

function downloadAsPdfFile(guide) {
  const blob = new Blob([guide.content], { type: 'application/pdf' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = `${guide.id}.pdf`;
  a.click();
  URL.revokeObjectURL(url);
}

export function PdfResources() {
  const [preview, setPreview] = useState(null);

  return (
    <section className="space-y-4">
      <div className="flex items-center justify-between">
        <h2 className="text-lg font-bold text-white">Preparedness Notes &amp; PDF Guides</h2>
        <span className="text-xs text-slate-400">View &amp; Download Offline</span>
      </div>

      <ResponsiveGrid>
        {pdfGuides.map((guide) => (
          <Card key={guide.id} className="flex flex-col justify-between gap-4">
            <div>
              <div className="flex items-center justify-between">
                <Badge>{guide.category}</Badge>
                <span className="text-xs text-slate-500">{guide.pages}</span>
              </div>
              <h3 className="mt-3 text-base font-semibold text-white">{guide.title}</h3>
            </div>
            <div className="flex gap-2">
              <Button size="sm" variant="secondary" onClick={() => setPreview(guide)}>
                View
              </Button>
              <Button size="sm" onClick={() => downloadAsPdfFile(guide)}>
                Download PDF
              </Button>
            </div>
          </Card>
        ))}
      </ResponsiveGrid>

      {preview && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/80 p-4 backdrop-blur-sm">
          <Card className="w-full max-w-lg space-y-4">
            <div className="flex items-center justify-between">
              <h3 className="text-base font-bold text-white">{preview.title}</h3>
              <button
                type="button"
                onClick={() => setPreview(null)}
                className="text-slate-400 hover:text-white cursor-pointer"
              >
                ✕
              </button>
            </div>
            <pre className="whitespace-pre-wrap rounded-xl border border-slate-800 bg-slate-950 p-4 text-xs leading-relaxed text-slate-300 font-sans">
              {preview.content}
            </pre>
            <div className="flex justify-end gap-2">
              <Button size="sm" variant="secondary" onClick={() => window.print()}>
                Print / Save PDF
              </Button>
              <Button size="sm" onClick={() => downloadAsPdfFile(preview)}>
                Download PDF
              </Button>
            </div>
          </Card>
        </div>
      )}
    </section>
  );
}
