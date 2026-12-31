import crypto from 'crypto';
import { getQuery, runQuery } from './db.js';

const TOKEN_SECRET = process.env.AUTH_SECRET || 'alterbook-dev-secret-change-me';
const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const USERNAME_REGEX = /^[a-zA-Z0-9_]{3,24}$/;

export function hashPassword(password) {
  const salt = crypto.randomBytes(16).toString('hex');
  const derived = crypto.scryptSync(password, salt, 64).toString('hex');
  return `${salt}:${derived}`;
}

export function verifyPassword(password, storedHash) {
  const [salt, keyHex] = storedHash.split(':');
  if (!salt || !keyHex) return false;
  const derived = crypto.scryptSync(password, salt, 64);
  const keyBuf = Buffer.from(keyHex, 'hex');
  if (derived.length !== keyBuf.length) return false;
  return crypto.timingSafeEqual(derived, keyBuf);
}

export function signToken(payload) {
  const data = Buffer.from(
    JSON.stringify({ ...payload, exp: Date.now() + 7 * 24 * 60 * 60 * 1000 })
  ).toString('base64url');
  const sig = crypto
    .createHmac('sha256', TOKEN_SECRET)
    .update(data)
    .digest('base64url');
  return `${data}.${sig}`;
}

export function verifyToken(token) {
  if (!token || !token.includes('.')) return null;
  const [data, sig] = token.split('.');
  const expected = crypto
    .createHmac('sha256', TOKEN_SECRET)
    .update(data)
    .digest('base64url');
  if (sig.length !== expected.length) return null;
  if (!crypto.timingSafeEqual(Buffer.from(sig), Buffer.from(expected))) {
    return null;
  }
  const parsed = JSON.parse(Buffer.from(data, 'base64url').toString('utf8'));
  if (!parsed.exp || Date.now() > parsed.exp) return null;
  return parsed;
}

export function validateRegisterInput({ username, email, displayName, password }) {
  if (!username || !USERNAME_REGEX.test(username.trim())) {
    return 'Username must be 3-24 characters (letters, numbers, underscores).';
  }
  if (!email || !EMAIL_REGEX.test(email.trim())) {
    return 'Please enter a valid email address.';
  }
  if (!displayName || displayName.trim().length < 2) {
    return 'Display name must be at least 2 characters.';
  }
  if (!password || password.length < 8) {
    return 'Password must be at least 8 characters.';
  }
  return null;
}

export async function registerUser({ username, email, displayName, password }) {
  const error = validateRegisterInput({ username, email, displayName, password });
  if (error) return { status: 400, error };

  const cleanUsername = username.trim().toLowerCase();
  const cleanEmail = email.trim().toLowerCase();
  const existing = await getQuery(
    'SELECT id FROM users WHERE username = ? OR email = ?',
    [cleanUsername, cleanEmail]
  );
  if (existing) {
    return { status: 409, error: 'Username or email is already registered.' };
  }

  const passwordHash = hashPassword(password);
  const result = await runQuery(
    'INSERT INTO users (username, email, display_name, password_hash) VALUES (?, ?, ?, ?)',
    [cleanUsername, cleanEmail, displayName.trim(), passwordHash]
  );

  const user = {
    id: result.id,
    username: cleanUsername,
    email: cleanEmail,
    displayName: displayName.trim(),
  };
  return { status: 201, user, token: signToken({ id: user.id, username: user.username }) };
}

export async function loginUser({ email, password }) {
  if (!email || !EMAIL_REGEX.test(email.trim())) {
    return { status: 400, error: 'Please enter a valid email address.' };
  }
  if (!password) {
    return { status: 400, error: 'Password is required.' };
  }

  const row = await getQuery(
    'SELECT id, username, email, display_name, password_hash FROM users WHERE email = ?',
    [email.trim().toLowerCase()]
  );
  if (!row || !verifyPassword(password, row.password_hash)) {
    return { status: 401, error: 'Invalid email or password.' };
  }

  const user = {
    id: row.id,
    username: row.username,
    email: row.email,
    displayName: row.display_name,
  };
  return { status: 200, user, token: signToken({ id: user.id, username: user.username }) };
}
