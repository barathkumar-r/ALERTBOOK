import { useState } from 'react';
import { AuthModal } from './auth/AuthModal';
import { Dashboard } from './dashboard/Dashboard';

const features = [
  {
    title: 'Shared Feed & Stories',
    description: 'Publish updates, photos, and threads that sync seamlessly across web and mobile.',
    badge: 'Real-time',
  },
  {
    title: 'Unified Backend',
    description: 'One Express + SQLite API powering both your browser and Flutter mobile experience.',
    badge: 'Fast API',
  },
  {
    title: 'Private Circles',
    description: 'Curate close-knit spaces for friends, teams, and communities without noise.',
    badge: 'Secure',
  },
];

export default function App() {
  const [menuOpen, setMenuOpen] = useState(false);
  const [authMode, setAuthMode] = useState(null);
  const [user, setUser] = useState(() => {
    try {
      const saved = localStorage.getItem('alterbook_user');
      return saved ? JSON.parse(saved) : null;
    } catch {
      return null;
    }
  });

  const handleLogout = () => {
    localStorage.removeItem('alterbook_token');
    localStorage.removeItem('alterbook_user');
    setUser(null);
  };

  if (user) {
    return <Dashboard user={user} onLogout={handleLogout} />;
  }

  return (
    <div className="min-h-screen bg-slate-950 text-slate-100 flex flex-col">
      {/* Navbar */}
      <header className="sticky top-0 z-30 border-b border-slate-800/80 bg-slate-950/80 backdrop-blur">
        <div className="mx-auto flex max-w-6xl items-center justify-between px-4 py-4 sm:px-6 lg:px-8">
          <a href="#top" className="flex items-center gap-2.5">
            <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-indigo-500 to-violet-600 font-bold text-white shadow-lg shadow-indigo-500/25">
              A
            </div>
            <span className="text-xl font-bold tracking-tight text-white">Alterbook</span>
          </a>

          <nav className="hidden items-center gap-8 text-sm font-medium text-slate-300 md:flex">
            <a href="#features" className="hover:text-white transition-colors">Features</a>
            <a href="#mobile" className="hover:text-white transition-colors">Mobile</a>
            <a href="#community" className="hover:text-white transition-colors">Community</a>
          </nav>

          <div className="hidden items-center gap-3 md:flex">
            {user ? (
              <>
                <span className="text-sm text-slate-300">@{user.username}</span>
                <button
                  type="button"
                  onClick={handleLogout}
                  className="rounded-lg border border-slate-700 px-4 py-2 text-sm font-medium text-slate-200 hover:bg-slate-800 transition-colors"
                >
                  Log out
                </button>
              </>
            ) : (
              <>
                <button
                  type="button"
                  onClick={() => setAuthMode('login')}
                  className="rounded-lg px-4 py-2 text-sm font-medium text-slate-300 hover:bg-slate-800/70 hover:text-white transition-colors"
                >
                  Sign in
                </button>
                <button
                  type="button"
                  onClick={() => setAuthMode('register')}
                  className="rounded-lg bg-indigo-600 px-4 py-2 text-sm font-semibold text-white shadow-md shadow-indigo-600/25 hover:bg-indigo-500 transition-colors"
                >
                  Get started
                </button>
              </>
            )}
          </div>

          <button
            type="button"
            onClick={() => setMenuOpen((prev) => !prev)}
            className="inline-flex items-center justify-center rounded-lg p-2 text-slate-300 hover:bg-slate-800 md:hidden"
            aria-label="Toggle navigation menu"
          >
            <svg className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              {menuOpen ? (
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
              ) : (
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4 6h16M4 12h16M4 18h16" />
              )}
            </svg>
          </button>
        </div>

        {menuOpen && (
          <div className="border-t border-slate-800 bg-slate-950 px-4 py-4 md:hidden">
            <div className="flex flex-col gap-3 text-sm font-medium text-slate-300">
              <a href="#features" onClick={() => setMenuOpen(false)} className="py-1 hover:text-white">Features</a>
              <a href="#mobile" onClick={() => setMenuOpen(false)} className="py-1 hover:text-white">Mobile</a>
              <a href="#community" onClick={() => setMenuOpen(false)} className="py-1 hover:text-white">Community</a>
              <div className="mt-2 flex flex-col gap-2 border-t border-slate-800 pt-3">
                <button type="button" className="w-full rounded-lg border border-slate-700 py-2 text-slate-200">
                  Sign in
                </button>
                <button type="button" className="w-full rounded-lg bg-indigo-600 py-2 font-semibold text-white">
                  Get started
                </button>
              </div>
            </div>
          </div>
        )}
      </header>

      {/* Hero */}
      <main id="top" className="flex-1">
        <section className="relative overflow-hidden px-4 py-20 sm:px-6 sm:py-28 lg:px-8">
          <div className="mx-auto max-w-4xl text-center">
            <span className="inline-flex items-center gap-2 rounded-full border border-indigo-500/30 bg-indigo-500/10 px-3.5 py-1 text-xs font-medium text-indigo-300">
              Cross-platform social space
            </span>
            <h1 className="mt-6 text-4xl font-extrabold tracking-tight text-white sm:text-6xl">
              Your world,{' '}
              <span className="bg-gradient-to-r from-indigo-400 to-violet-400 bg-clip-text text-transparent">
                synced everywhere
              </span>
            </h1>
            <p className="mx-auto mt-6 max-w-2xl text-base leading-relaxed text-slate-400 sm:text-lg">
              Alterbook brings your posts, circles, and conversations together across a fast React web app and a native Flutter mobile experience.
            </p>
            <div className="mt-10 flex flex-col items-center justify-center gap-4 sm:flex-row">
              {user ? (
                <button
                  type="button"
                  onClick={handleLogout}
                  className="w-full rounded-xl border border-slate-700 bg-slate-900/60 px-6 py-3.5 text-sm font-semibold text-slate-200 hover:bg-slate-800 transition-colors sm:w-auto"
                >
                  Signed in as {user.displayName} · Log out
                </button>
              ) : (
                <button
                  type="button"
                  onClick={() => setAuthMode('register')}
                  className="w-full rounded-xl bg-indigo-600 px-6 py-3.5 text-sm font-semibold text-white shadow-lg shadow-indigo-600/25 hover:bg-indigo-500 transition-colors sm:w-auto"
                >
                  Create free account
                </button>
              )}
              <a
                href="#features"
                className="w-full rounded-xl border border-slate-700 bg-slate-900/60 px-6 py-3.5 text-sm font-semibold text-slate-200 hover:bg-slate-800 transition-colors sm:w-auto"
              >
                Explore features
              </a>
            </div>
          </div>
        </section>

        {/* Features */}
        <section id="features" className="border-t border-slate-800/80 bg-slate-900/30 px-4 py-16 sm:px-6 lg:px-8">
          <div className="mx-auto max-w-6xl">
            <div className="text-center">
              <h2 className="text-2xl font-bold text-white sm:text-3xl">Built for web and mobile</h2>
              <p className="mt-2 text-sm text-slate-400 sm:text-base">
                Everything you need to connect, share, and stay in sync.
              </p>
            </div>
            <div className="mt-12 grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
              {features.map((feature) => (
                <div
                  key={feature.title}
                  className="rounded-2xl border border-slate-800 bg-slate-900/70 p-6 shadow-sm hover:border-indigo-500/40 transition-colors"
                >
                  <span className="inline-block rounded-md bg-indigo-500/15 px-2.5 py-1 text-xs font-medium text-indigo-300">
                    {feature.badge}
                  </span>
                  <h3 className="mt-4 text-lg font-semibold text-white">{feature.title}</h3>
                  <p className="mt-2 text-sm leading-relaxed text-slate-400">{feature.description}</p>
                </div>
              ))}
            </div>
          </div>
        </section>
      </main>

      {/* Footer */}
      <footer id="community" className="border-t border-slate-800/80 px-4 py-8 text-center text-xs text-slate-500 sm:px-6 lg:px-8">
        © {new Date().getFullYear()} Alterbook. Built with React, Tailwind CSS, Flutter &amp; Express.
      </footer>

      {authMode && (
        <AuthModal
          initialMode={authMode}
          onClose={() => setAuthMode(null)}
          onSuccess={(loggedInUser) => {
            setUser(loggedInUser);
            setAuthMode(null);
          }}
        />
      )}
    </div>
  );
}
