```bat
@echo off
chcp 65001 >nul
title Восстановление SSL-сертификатов

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Запусти файл от имени администратора!
    pause
    exit /b 1
)

echo =====================================
echo   ВОССТАНОВЛЕНИЕ SSL-СЕРТИФИКАТОВ
echo =====================================
echo.

echo [1/4] Синхронизация времени...
net start w32time >nul 2>&1
w32tm /resync

echo.
echo [2/4] Получение корневых сертификатов...
certutil -generateSSTFromWU roots.sst

if errorlevel 1 (
    echo Не удалось получить сертификаты.
    echo Проверь подключение к Windows Update.
    pause
    exit /b 1
)

echo.
echo [3/4] Установка корневых сертификатов...
certutil -addstore -f root roots.sst

echo.
echo [4/4] Очистка временного файла...
del roots.sst

echo.
echo =====================================
echo   ГОТОВО! Перезагрузи VM.
echo =====================================
pause
```