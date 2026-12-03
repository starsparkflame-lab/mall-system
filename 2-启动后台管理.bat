@echo off
chcp 65001 >nul
title Admin 8081 - management console
cd /d D:\JavaEE\springbootr3e34gsk\src\main\resources\admin\admin
echo Starting admin frontend on port 8081 ...
echo.
call npm run serve
pause >nul
