import { useState } from 'react';
import { AdminDashboard } from './AdminDashboard';
import { AwarenessModule } from '../awareness/AwarenessModule';
import { AwarenessQuiz } from '../awareness/AwarenessQuiz';
import { DisasterExamples } from '../awareness/DisasterExamples';
import { DisasterLessons } from '../awareness/DisasterLessons';
import { EmergencyKitGuide } from '../awareness/EmergencyKitGuide';
import { LearningLibrary } from '../awareness/LearningLibrary';
import { PdfResources } from '../awareness/PdfResources';
import { PreparednessGuide } from '../awareness/PreparednessGuide';
import { ProgressTracker } from '../awareness/ProgressTracker';
import { ReportingGuide } from '../awareness/ReportingGuide';
import { ResponseGuide } from '../awareness/ResponseGuide';
import { VerifiedGuidelines } from '../awareness/VerifiedGuidelines';
import { SafetyInstructions } from '../awareness/SafetyInstructions';
import { EmergencyDirectory } from '../directory/EmergencyDirectory';
import { HelpCenter } from '../directory/HelpCenter';
import { Badge, Button, Card, ResponsiveContainer, ResponsiveGrid } from '../design-system';

const emergencyContacts = [
  { name: 'Emergency Services', number: '911', role: 'Police · Fire · Medical' },
  { name: 'Crisis Support Line', number: '988', role: '24/7 Mental Health Support' },
  { name: 'Campus / Local Security', number: '+1 (555) 014-8900', role: '24/7 Dispatch' },
];

const safetyTopics = [
  {
    title: 'Account & Privacy Checkup',
    tag: 'Privacy',
    summary: 'Review active sessions, circle permissions, and two-step verification.',
  },
  {
    title: 'Location Sharing Controls',
    tag: 'Safety',
    summary: 'Share live check-ins only with trusted circles for a set duration.',
  },
  {
    title: 'Harassment & Block Tools',
    tag: 'Community',
    summary: 'Mute keywords, restrict replies, and report unsafe behavior.',
  },
];

const quickActions = [
  { label: 'Share Check-In', detail: 'Notify trusted circle you are safe' },
  { label: 'New Post', detail: 'Publish an update to your feed' },
  { label: 'Safety Alert', detail: 'Send urgent ping to emergency contacts' },
  { label: 'Manage Circles', detail: 'Update who sees your activity' },
];

export function Dashboard({ user, onLogout }) {
  const [activeAlert, setActiveAlert] = useState('');

  return (
    <div className="min-h-screen bg-slate-950 text-slate-100">
      <header className="border-b border-slate-800/80 bg-slate-950/90 backdrop-blur">
        <ResponsiveContainer className="flex items-center justify-between py-4">
          <div className="flex items-center gap-3">
            <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-indigo-500 to-violet-600 font-bold text-white">
              A
            </div>
            <div>
              <p className="text-sm font-bold text-white">Alterbook Dashboard</p>
              <p className="text-xs text-slate-400">Signed in as @{user.username}</p>
            </div>
          </div>
          <Button variant="secondary" size="sm" onClick={onLogout}>
            Log out
          </Button>
        </ResponsiveContainer>
      </header>

      <main className="py-10">
        <ResponsiveContainer className="space-y-10">
          {activeAlert && (
            <div className="flex items-center justify-between rounded-xl border border-indigo-500/40 bg-indigo-500/10 px-4 py-3 text-sm text-indigo-200">
              <span>{activeAlert}</span>
              <button
                type="button"
                onClick={() => setActiveAlert('')}
                className="text-xs font-semibold text-indigo-300 hover:text-white"
              >
                Dismiss
              </button>
            </div>
          )}

          {/* Quick Actions */}
          <section>
            <h2 className="text-lg font-bold text-white">Quick Actions</h2>
            <div className="mt-4 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
              {quickActions.map((action) => (
                <button
                  key={action.label}
                  type="button"
                  onClick={() => setActiveAlert(`Action triggered: ${action.label}`)}
                  className="rounded-2xl border border-slate-800 bg-slate-900/70 p-4 text-left hover:border-indigo-500/50 transition-colors cursor-pointer"
                >
                  <p className="text-sm font-semibold text-white">{action.label}</p>
                  <p className="mt-1 text-xs text-slate-400">{action.detail}</p>
                </button>
              ))}
            </div>
          </section>

          {/* Emergency Contacts */}
          <section>
            <h2 className="text-lg font-bold text-white">Emergency Contacts</h2>
            <ResponsiveGrid className="mt-4">
              {emergencyContacts.map((contact) => (
                <Card key={contact.name}>
                  <Badge>Emergency</Badge>
                  <h3 className="mt-3 text-base font-semibold text-white">{contact.name}</h3>
                  <p className="mt-1 text-xs text-slate-400">{contact.role}</p>
                  <p className="mt-3 text-lg font-bold text-indigo-400">{contact.number}</p>
                </Card>
              ))}
            </ResponsiveGrid>
          </section>

          {/* Safety Topics */}
          <section>
            <h2 className="text-lg font-bold text-white">Safety Topics</h2>
            <ResponsiveGrid className="mt-4">
              {safetyTopics.map((topic) => (
                <Card key={topic.title}>
                  <Badge>{topic.tag}</Badge>
                  <h3 className="mt-3 text-base font-semibold text-white">{topic.title}</h3>
                  <p className="mt-2 text-sm text-slate-400">{topic.summary}</p>
                </Card>
              ))}
            </ResponsiveGrid>
          </section>

          <AwarenessModule />
          <PreparednessGuide />
          <DisasterLessons />
          <SafetyInstructions />
          <DisasterExamples />
          <ResponseGuide />
          <EmergencyKitGuide />
          <AwarenessQuiz />
          <VerifiedGuidelines />
          <ReportingGuide />
          <HelpCenter />
          <LearningLibrary />
          <ProgressTracker />
          <PdfResources />
          <AdminDashboard />
          <EmergencyDirectory />
        </ResponsiveContainer>
      </main>
    </div>
  );
}
