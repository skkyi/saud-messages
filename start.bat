@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul || (echo Node.js 18+ is required: https://nodejs.org & pause & exit /b 1)
if not exist .env (
  copy .env.example .env >nul
  echo Fill SESSION_SECRET / ADMIN_PASSWORD / DATABASE_URL in .env then run again.
  notepad .env
  pause & exit /b 0
)
if not exist node_modules call npm install --omit=dev
node server/index.js
pause
