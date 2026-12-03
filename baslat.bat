@echo off
chcp 65001 > nul
title Marmara Üniversitesi SBF Kütüphane Sistemi
echo ========================================================
echo  Marmara Universitesi Siyasal Bilgiler Fakultesi
echo  Kutuphane Yonetim ve Katalog Sistemi (TR / FR / EN)
echo ========================================================
echo.

cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
    if exist "C:\Program Files\nodejs\node.exe" (
        set "PATH=%PATH%;C:\Program Files\nodejs"
    ) else (
        goto :NO_NODE
    )
)

if not exist node_modules\express goto :INSTALL_DEPS
goto :RUN_SERVER

:INSTALL_DEPS
echo [*] Gerekli paketler yukleniyor, lutfen bekleyin...
call npm install --no-audit --no-fund
echo [*] Kurulum tamamlandi.
echo.

:RUN_SERVER
echo [*] Kutuphane sunucusu baslatiliyor...
echo [*] Yerel erisim: http://localhost:3000
echo [*] Tarayici otomatik aciliyor...
start http://localhost:3000
node server.js
pause
exit /b

:NO_NODE
echo [!] HATA: Bu sistemi calistirmak icin bilgisayarinizda Node.js kurulu olmalidir!
echo [*] Node.js henuz tespit edilemedi.
echo [*] Resmi indirme sayfasi tarayicinizda aciliyor:
echo     https://nodejs.org
start https://nodejs.org
echo.
echo Kurulumu tamamladiktan sonra bu pencereyi kapatip baslat.bat dosyasini tekrar calistirin.
echo ========================================================
pause
exit /b
