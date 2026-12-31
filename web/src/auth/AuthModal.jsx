import { useState } from 'react';
import { Button, Card } from '../design-system';
import { validateAuthForm } from './validation';

const API_BASE = import.meta.env.VITE_API_URL || 'http://localhost:4000';

export function AuthModal({ initialMode = 'login', onClose, onSuccess }) {
  const [mode, setMode] = useState(initialMode);
  const [form, setForm] = useState({
    username: '',
    displayName: '',
    email: '',
    password: '',
  });
  const [errors, setErrors] = useState({});
  const [serverError, setServerError] = useState('');
  const [submitting, setSubmitting] = useState(false);

  const handleChange = (field) => (e) => {
    setForm((prev) => ({ ...prev, [field]: e.target.value }));
    setErrors((prev) => ({ ...prev, [field]: undefined }));
    setServerError('');
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    const validationErrors = validateAuthForm(mode, form);
    if (Object.keys(validationErrors).length > 0) {
      setErrors(validationErrors);
      return;
    }

    setSubmitting(true);
    setServerError('');
    try {
      const endpoint = mode === 'register' ? '/api/auth/register' : '/api/auth/login';
      const res = await fetch(`${API_BASE}${endpoint}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(form),
      });
      const data = await res.json();
      if (!res.ok) {
        setServerError(data.error || 'Authentication failed.');
        return;
      }
      localStorage.setItem('alterbook_token', data.token);
      localStorage.setItem('alterbook_user', JSON.stringify(data.user));
      onSuccess(data.user, data.token);
    } catch {
      setServerError('Unable to reach Alterbook server.');
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/80 p-4 backdrop-blur-sm">
      <Card className="w-full max-w-md relative">
        <button
          type="button"
          onClick={onClose}
          className="absolute right-4 top-4 text-slate-400 hover:text-white"
          aria-label="Close modal"
        >
          ✕
        </button>

        <h2 className="text-xl font-bold text-white">
          {mode === 'register' ? 'Create your Alterbook account' : 'Sign in to Alterbook'}
        </h2>
        <p className="mt-1 text-xs text-slate-400">
          {mode === 'register'
            ? 'Join Alterbook across web and mobile.'
            : 'Welcome back. Enter your credentials below.'}
        </p>

        {serverError && (
          <div className="mt-4 rounded-lg border border-red-500/40 bg-red-500/10 px-3 py-2 text-xs text-red-300">
            {serverError}
          </div>
        )}

        <form onSubmit={handleSubmit} className="mt-5 space-y-4" noValidate>
          {mode === 'register' && (
            <>
              <div>
                <label className="block text-xs font-medium text-slate-300">Username</label>
                <input
                  type="text"
                  value={form.username}
                  onChange={handleChange('username')}
                  placeholder="alex_dev"
                  className="mt-1 w-full rounded-xl border border-slate-700 bg-slate-950 px-3.5 py-2.5 text-sm text-white focus:border-indigo-500 focus:outline-none"
                />
                {errors.username && <p className="mt-1 text-xs text-red-400">{errors.username}</p>}
              </div>

              <div>
                <label className="block text-xs font-medium text-slate-300">Display Name</label>
                <input
                  type="text"
                  value={form.displayName}
                  onChange={handleChange('displayName')}
                  placeholder="Alex Rivera"
                  className="mt-1 w-full rounded-xl border border-slate-700 bg-slate-950 px-3.5 py-2.5 text-sm text-white focus:border-indigo-500 focus:outline-none"
                />
                {errors.displayName && (
                  <p className="mt-1 text-xs text-red-400">{errors.displayName}</p>
                )}
              </div>
            </>
          )}

          <div>
            <label className="block text-xs font-medium text-slate-300">Email</label>
            <input
              type="email"
              value={form.email}
              onChange={handleChange('email')}
              placeholder="alex@example.com"
              className="mt-1 w-full rounded-xl border border-slate-700 bg-slate-950 px-3.5 py-2.5 text-sm text-white focus:border-indigo-500 focus:outline-none"
            />
            {errors.email && <p className="mt-1 text-xs text-red-400">{errors.email}</p>}
          </div>

          <div>
            <label className="block text-xs font-medium text-slate-300">Password</label>
            <input
              type="password"
              value={form.password}
              onChange={handleChange('password')}
              placeholder="At least 8 characters"
              className="mt-1 w-full rounded-xl border border-slate-700 bg-slate-950 px-3.5 py-2.5 text-sm text-white focus:border-indigo-500 focus:outline-none"
            />
            {errors.password && <p className="mt-1 text-xs text-red-400">{errors.password}</p>}
          </div>

          <Button type="submit" className="w-full" disabled={submitting}>
            {submitting
              ? 'Please wait...'
              : mode === 'register'
                ? 'Create account'
                : 'Sign in'}
          </Button>
        </form>

        <div className="mt-4 text-center text-xs text-slate-400">
          {mode === 'register' ? 'Already have an account?' : "Don't have an account?"}{' '}
          <button
            type="button"
            onClick={() => {
              setMode(mode === 'register' ? 'login' : 'register');
              setErrors({});
              setServerError('');
            }}
            className="font-semibold text-indigo-400 hover:text-indigo-300"
          >
            {mode === 'register' ? 'Sign in' : 'Create one'}
          </button>
        </div>
      </Card>
    </div>
  );
}
