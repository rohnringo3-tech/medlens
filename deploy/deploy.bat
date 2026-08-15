@echo off
rem MedLens production deploy — builds dist\ from runtime files and ships the Worker
cd /d "%~dp0"
if not exist dist mkdir dist
copy /y ..\index.html dist\ >nul
copy /y ..\sw.js dist\ >nul
copy /y ..\manifest.webmanifest dist\ >nul
copy /y ..\icon.svg dist\ >nul
copy /y ..\icon-192.png dist\ >nul
copy /y ..\icon-512.png dist\ >nul
copy /y ..\icon-512-maskable.png dist\ >nul
copy /y ..\apple-touch-icon.png dist\ >nul
echo dist\ refreshed.
call npx wrangler deploy
