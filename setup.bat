@echo off
chcp 65001 >nul
echo === 1/3: Python kutubxonalari ===
cd /d "%~dp0backend"
python -m venv venv
call venv\Scripts\activate
pip install -r requirements.txt
if not exist .env copy .env.example .env
echo === 2/3: Node.js kutubxonalari ===
cd /d "%~dp0frontend"
call npm install
echo === 3/3: Mini App'ni yig'ish (build) ===
call npm run build
echo.
echo TAYYOR! Endi backend\.env faylini to'ldiring va run.bat ni ishga tushiring.
pause
