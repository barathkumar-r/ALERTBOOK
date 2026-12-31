import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import { getQuery, initDb, runQuery } from './db.js';
import { loginUser, registerUser, verifyToken } from './auth.js';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 4000;

app.use(cors());
app.use(express.json({ limit: '100kb' }));
app.use((_req, res, next) => {
  res.setHeader('X-Content-Type-Options', 'nosniff');
  res.setHeader('X-Frame-Options', 'DENY');
  res.setHeader('Referrer-Policy', 'strict-origin-when-cross-origin');
  next();
});

function requireAuth(req, res, next) {
  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  const payload = verifyToken(token);
  if (!payload) return res.status(401).json({ error: 'Unauthorized' });
  req.user = payload;
  return next();
}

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

app.get('/api/progress', async (req, res) => {
  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  const payload = verifyToken(token);
  if (!payload) return res.status(401).json({ error: 'Unauthorized' });

  const row = await getQuery(
    'SELECT completed_lessons, quiz_score, quiz_total, updated_at FROM user_progress WHERE user_id = ?',
    [payload.id]
  );
  if (!row) {
    return res.json({ completedLessons: [], quizScore: 0, quizTotal: 4 });
  }
  return res.json({
    completedLessons: JSON.parse(row.completed_lessons || '[]'),
    quizScore: row.quiz_score,
    quizTotal: row.quiz_total,
    updatedAt: row.updated_at,
  });
});

app.put('/api/progress', requireAuth, async (req, res) => {
  const { completedLessons = [], quizScore = 0, quizTotal = 4 } = req.body || {};
  if (!Array.isArray(completedLessons) || typeof quizScore !== 'number' || quizScore < 0 || quizScore > quizTotal) {
    return res.status(400).json({ error: 'Invalid progress payload' });
  }
  await runQuery(
    `INSERT INTO user_progress (user_id, completed_lessons, quiz_score, quiz_total, updated_at)
     VALUES (?, ?, ?, ?, CURRENT_TIMESTAMP)
     ON CONFLICT(user_id) DO UPDATE SET
       completed_lessons = excluded.completed_lessons,
       quiz_score = excluded.quiz_score,
       quiz_total = excluded.quiz_total,
       updated_at = CURRENT_TIMESTAMP`,
    [req.user.id, JSON.stringify(completedLessons.slice(0, 50)), quizScore, quizTotal]
  );
  return res.json({ status: 'saved', completedLessons, quizScore, quizTotal });
});

app.get('/api/admin/stats', async (_req, res) => {
  try {
    const userRow = await getQuery('SELECT COUNT(*) as count FROM users');
    const progressRow = await getQuery(
      'SELECT COUNT(*) as learners, AVG(quiz_score) as avgScore FROM user_progress'
    );
    return res.json({
      userCount: userRow?.count || 0,
      directoryRecords: 4,
      learningStats: {
        activeLearners: progressRow?.learners || 0,
        avgQuizScore: Number((progressRow?.avgScore || 0).toFixed(1)),
      },
      recentActivity: [
        'New user registration synced',
        'Emergency Directory verified',
        'Awareness Quiz results updated',
        'PDF Safety Guides accessed',
      ],
    });
  } catch (err) {
    console.error('Admin stats error:', err);
    return res.status(500).json({ error: 'Internal server error' });
  }
});

app.get('/api/admin/users', async (req, res) => {
  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  const payload = verifyToken(token);
  if (!payload) return res.status(401).json({ error: 'Unauthorized' });

  const users = await new Promise((resolve, reject) => {
    import('./db.js').then(({ db }) => {
      db.all('SELECT id, username, email, display_name, created_at FROM users ORDER BY id DESC', (err, rows) => {
        if (err) return reject(err);
        resolve(rows || []);
      });
    });
  });
  return res.json({ users });
});

app.delete('/api/admin/users/:id', async (req, res) => {
  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  const payload = verifyToken(token);
  if (!payload) return res.status(401).json({ error: 'Unauthorized' });

  await runQuery('DELETE FROM users WHERE id = ?', [req.params.id]);
  return res.json({ status: 'deleted' });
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
