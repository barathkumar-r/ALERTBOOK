const API_BASE = import.meta.env.VITE_API_URL || 'http://localhost:4000';

export function sanitizeText(value) {
  return String(value ?? '').replace(/[<>]/g, '').trim();
}

export async function apiRequest(path, { method = 'GET', body, token } = {}) {
  const authToken = token || localStorage.getItem('alterbook_token');
  const headers = { 'Content-Type': 'application/json' };
  if (authToken) {
    headers.Authorization = `Bearer ${authToken}`;
  }

  const res = await fetch(`${API_BASE}${path}`, {
    method,
    headers,
    body: body ? JSON.stringify(body) : undefined,
  });

  if (res.status === 401) {
    localStorage.removeItem('alterbook_token');
    localStorage.removeItem('alterbook_user');
  }

  const data = await res.json().catch(() => ({}));
  if (!res.ok) {
    throw new Error(data.error || 'Request failed');
  }
  return data;
}
