@echo off
chcp 65001 >nul
title Backend 8088 - springbootr3e34gsk
cd /d D:\JavaEE\springbootr3e34gsk
echo Starting backend on port 8088 ...
echo.
java -jar target\springbootr3e34gsk-0.0.1-SNAPSHOT.jar
echo.
echo Backend stopped. Press any key to close.
pause >nul
