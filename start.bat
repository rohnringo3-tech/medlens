@echo off
title MedLens
cd /d "%~dp0"
start "" http://localhost:7860
node server.js
