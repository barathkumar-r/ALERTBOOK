import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import { initDb } from './db.js';
import { loginUser, registerUser, verifyToken } from './auth.js';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 4000;

app.use(cors());
app.use(express.json());

app.get('/api/health', (_req, res) => {
  res.json({ status: 'ok', service: 'alterbook-backend' });
});

app.post('/api/auth/register', async (req, res) => {
  try {
    const result = await registerUser(req.body || {});
    if (result.error) return res.status(result.status).json({ error: result.error });
    return res.status(201).json({ user: result.user, token: result.token });
  } catch (err) {
    console.error('Register error:', err);
    return res.status(500).json({ error: 'Internal server error' });
  }
});

app.post('/api/auth/login', async (req, res) => {
  try {
    const result = await loginUser(req.body || {});
    if (result.error) return res.status(result.status).json({ error: result.error });
    return res.status(200).json({ user: result.user, token: result.token });
  } catch (err) {
    console.error('Login error:', err);
    return res.status(500).json({ error: 'Internal server error' });
  }
});

app.post('/api/auth/logout', (_req, res) => {
  res.json({ status: 'logged_out' });
});

app.get('/api/auth/me', (req, res) => {
  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  const payload = verifyToken(token);
  if (!payload) return res.status(401).json({ error: 'Unauthorized' });
  return res.json({ user: payload });
});

initDb()
  .then(() => {
    app.listen(PORT, () => {
      console.log(`Alterbook backend listening on http://localhost:${PORT}`);
    });
  })
  .catch((err) => {
    console.error('Failed to initialize database:', err);
    process.exit(1);
  });
