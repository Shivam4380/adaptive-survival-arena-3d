@echo off
title Adaptive Survival Arena 3D - Python PyTorch AI Server
cd /d "%~dp0"
echo Starting Python PyTorch AI Server on http://127.0.0.1:8000 ...
start "" http://127.0.0.1:8000
python backend\server.py
pause
