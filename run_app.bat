@echo off
echo ===========================================
echo       STARTING G-LITE AI SYSTEM
echo ===========================================

echo 1. Launching Backend (Python/FastAPI)...
start "G-liteAi Backend" cmd /k "cd backend && uvicorn main:app --host 0.0.0.0 --port 8000 --reload"

echo 2. Launching Frontend (React/Vite)...
start "G-liteAi Frontend" cmd /k "npm run dev"

echo ===========================================
echo SYSTEM STARTED
echo -------------------------------------------
echo Frontend UI: http://localhost:5173
echo Backend API: http://localhost:8000
echo ===========================================
pause
