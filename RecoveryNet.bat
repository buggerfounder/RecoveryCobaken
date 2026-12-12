```bat
@echo off
chcp 65001 >nul
title Восстановление сети

echo =====================================
echo       ВОССТАНОВЛЕНИЕ СЕТИ
echo =====================================
echo.

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Запусти BAT от имени администратора!
    pause
    exit /b 1
)

echo [1/4] Сброс DNS...
ipconfig /flushdns

echo.
echo [2/4] Сброс Winsock...
netsh winsock reset

echo.
echo [3/4] Обновление IP...
ipconfig /release
ipconfig /renew

echo.
echo [4/4] Проверка DNS...
nslookup api.github.com

echo.
echo =====================================
echo Готово. Перезагрузи VM.
echo =====================================
pause
```