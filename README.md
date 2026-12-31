# Alterbook

Cross-platform disaster preparedness, safety awareness, and community response platform built with **React + Tailwind CSS**, **Flutter**, and an **Express + SQLite** shared backend.

## Project Structure

- `web/` — React + Vite + Tailwind CSS web application
- `Source-Code/` — Flutter mobile application
- `backend/` — Express + SQLite REST API

## Running & Building

### 1. Shared Backend
```bash
cd backend
npm install
npm start
```
Runs on `http://localhost:4000` with `/api/health`, `/api/auth/*`, `/api/progress`, and `/api/admin/*`.

### 2. Web Application
```bash
cd web
npm install
npm run dev      # Development server
npm run build    # Production bundle in web/dist/
```

### 3. Flutter Mobile Application
```bash
cd Source-Code
flutter pub get
flutter run
flutter build apk --release
```
