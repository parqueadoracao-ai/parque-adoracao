@echo off
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Projecao-servidor.vbs" >nul 2>nul
powershell -NoProfile -Command "Get-CimInstance Win32_Process -Filter \"Name='node.exe'\" | Where-Object { $_.CommandLine -like '*server.js*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }"
echo.
echo   Servidor automatico removido. (O app e as musicas continuam.)
echo.
pause
