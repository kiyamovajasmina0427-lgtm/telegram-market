@echo off
chcp 65001 >nul
rem Dasturlash rejimi: o'zgarishlar darrov ko'rinadi (brauzerda http://localhost:5173)
start "Server (dev)" cmd /k "cd /d %~dp0backend && call venv\Scripts\activate && uvicorn app.main:app --reload --port 8000"
start "Mini App (dev)" cmd /k "cd /d %~dp0frontend && npm run dev"
