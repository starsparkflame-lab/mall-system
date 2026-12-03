@echo off
chcp 65001 >nul
title Front 8082 - mall shop
cd /d D:\JavaEE\springbootr3e34gsk\src\main\resources\front\front
echo Starting front shop on port 8082 ...
echo.
call npm run serve
pause >nul
