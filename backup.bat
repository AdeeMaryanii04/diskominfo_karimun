@echo off
REM Database Backup Script untuk Windows Task Scheduler
REM Jalankan: C:\wamp64\www\diskominfo\backup.bat

cd /d C:\wamp64\www\diskominfo

REM Run PHP backup script
C:\wamp64\bin\php\php8.1.31\php.exe tools/backup.php

REM Exit code
exit /b %errorlevel%
