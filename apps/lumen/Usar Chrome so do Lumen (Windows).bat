@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Faz o Lumen abrir num Chrome so dele (icone proprio na barra de tarefas).
rem Assim da para abrir e fechar o Chrome normal sem fechar o Lumen. Rode de novo para desfazer.
set "PERFIL=%LocalAppData%\Lumen Chrome"
echo.
echo   CHROME SO DO LUMEN
echo.
if exist "%PERFIL%\.ativado" goto desfazer
echo   Depois disto, o Lumen abre num Chrome separado, com icone proprio.
echo   Fechar o Chrome normal nao fecha mais o Lumen.
echo.
echo   ATENCAO: esse Chrome do Lumen comeca VAZIO. Faca num dia de teste, longe do culto:
echo    1. No Lumen aberto agora, va em Config - Backup e salve o arquivo.
echo    2. Feche o Lumen.
echo    3. Volte aqui.
echo.
choice /c SN /m "  Ja salvou o backup e fechou o Lumen"
if errorlevel 2 goto nada
if not exist "%PERFIL%" mkdir "%PERFIL%"
type nul > "%PERFIL%\.ativado"
echo.
echo   Ativado! O Lumen vai abrir agora no Chrome dele.
echo   Falta trazer os dados (uma vez so): Config - Backup - Restaurar e escolha o arquivo.
echo   Depois reconecte a pasta de midias.
echo.
call "%~dp0Abrir Projecao (Windows).bat"
pause
exit /b
:desfazer
echo   O Lumen ja abre no Chrome so dele.
choice /c SN /m "  Quer DESFAZER e voltar a abrir no Chrome normal"
if errorlevel 2 goto nada
del "%PERFIL%\.ativado"
echo   Pronto: o icone Lumen volta a abrir no Chrome normal.
pause
exit /b
:nada
echo   Nada foi mudado.
pause
