@echo off
chcp 65001 >nul
rem Haqiqiy ishga tushirish: bitta server (8000-port) Mini App'ni ham, API'ni ham beradi.
start "Server" cmd /k "cd /d %~dp0backend && call venv\Scripts\activate && uvicorn app.main:app --host 127.0.0.1 --port 8000"
start "Bot" cmd /k "cd /d %~dp0backend && call venv\Scripts\activate && python -m app.bot"
echo Server va Bot alohida oynalarda ochildi. Ularni yopmang.
echo Brauzerda tekshirish: http://127.0.0.1:8000
