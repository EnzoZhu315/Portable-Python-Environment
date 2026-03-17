@echo off
:: 解决中文路径乱码
chcp 65001 >nul
title SAP eBOM Automation Tool
color 0B

echo ==================================================
echo         SAP eBOM Automation Tool Starting
echo ==================================================
echo.

:: 1. 自动获取当前 .bat 所在的文件夹路径
set BASE_DIR=%~dp0

:: 2. 这里的 Python_Engine 必须和你截图里的文件夹名字一模一样
set PYTHON_EXE="%BASE_DIR%Python_Engine\python.exe"
set SCRIPT_PY="%BASE_DIR%bundle.py"

echo [1/2] Checking Engine: %PYTHON_EXE%
echo [2/2] Checking Script: %SCRIPT_PY%
echo --------------------------------------------------

:: 执行程序
%PYTHON_EXE% %SCRIPT_PY%

echo.
echo --------------------------------------------------
if %errorlevel% equ 0 (
    echo [SUCCESS] Task completed successfully!
) else (
    echo [ERROR] Program failed. 
    echo Please check if "Python_Engine" folder is next to this .bat file.
)
echo ==================================================
pause