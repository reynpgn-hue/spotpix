@echo off
chcp 65001 >nul
title Criar instalador do Jukebox Pix
cd /d "%~dp0"
echo ==========================================
echo  Criando o instalador do Jukebox Pix
echo  Isso leva alguns minutos na primeira vez.
echo ==========================================
echo.
call npm install
if errorlevel 1 goto erro
call npm run dist
if errorlevel 1 goto erro
echo.
echo Pronto! O instalador esta na pasta "dist":
echo   Jukebox Pix Setup 1.0.0.exe
start "" "%~dp0dist"
pause
exit /b
:erro
echo.
echo Algo deu errado. Copie a mensagem acima e envie para o Claude.
pause
