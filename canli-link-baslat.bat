@echo off
title Marmara SBF Kutuphanesi - Canli Yayin
echo ========================================================
echo  Marmara SBF Kutuphanesi - Canli Internet Yayini
echo ========================================================
echo.

cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
    if exist "C:\Program Files\nodejs\node.exe" (
        set "PATH=%PATH%;C:\Program Files\nodejs"
    )
)

echo [*] Yerel sunucu kontrol ediliyor...
netstat -ano | findstr 3000 > nul
if errorlevel 1 (
    echo [*] Kutuphane sunucusu arka planda baslatiliyor...
    start /b node server.js
    timeout /t 2 > nul
)

if exist cloudflared.exe goto :RUN_CLOUDFLARE

echo [*] cloudflared.exe bulunamadi.
echo [*] Node.js Tuneli (localtunnel) ile canli baglanti aciliyor...
echo [*] Asagidaki linki kopyalayip arkadaslariniza gonderebilirsiniz:
echo.
call npx localtunnel --port 3000
pause
exit /b

:RUN_CLOUDFLARE
echo [*] Cloudflare Tuneli baslatiliyor...
echo [*] Asagidaki trycloudflare.com linkini arkadasiniza iletiniz:
echo.
.\cloudflared.exe tunnel --url http://127.0.0.1:3000
pause
