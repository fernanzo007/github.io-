@echo off
chcp 65001 >nul
title Songolog Kontrol Paneli
cd /d "%~dp0"

where python >nul 2>&1
if errorlevel 1 (
    echo [HATA] Python bulunamadi. PATH ayarini kontrol et.
    pause
    exit /b 1
)

echo Panel baslatiliyor: http://127.0.0.1:8056
start "" "http://127.0.0.1:8056"
python panel.py
pause