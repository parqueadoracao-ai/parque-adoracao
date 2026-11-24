@echo off
chcp 65001 >nul
cd /d "%~dp0"

rem ---- 1) garante o servidor ligado (escondido) ----
curl -s -m 1 http://localhost:3000/ping >nul 2>nul
if errorlevel 1 (
  where node >nul 2>nul && powershell -NoProfile -WindowStyle Hidden -Command "Start-Process node -ArgumentList 'server.js' -WorkingDirectory '%~dp0.' -WindowStyle Hidden"
)

rem ---- 2) abre a versao mais nova do app ----
set "APP="
for /f "delims=" %%f in ('dir /b /o-d "*umen*.html" 2^>nul') do if not defined APP set "APP=%%f"
if not defined APP for /f "delims=" %%f in ('dir /b /o-d "*rojecao*.html" 2^>nul') do if not defined APP set "APP=%%f"
if not defined APP exit /b
set "CH=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CH%" set "CH=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CH%" set "CH=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if exist "%CH%" ( start "" "%CH%" "%~dp0%APP%" ) else ( start "" msedge "%~dp0%APP%" )
exit /b
