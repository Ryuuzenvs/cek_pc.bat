@echo off
title Audit Cepat PC Windows 10 Pro
echo ==========================================
echo 1. CPU & RAM
echo ==========================================
wmic cpu get Name,NumberOfCores,NumberOfLogicalProcessors /format:table
wmic computersystem get TotalPhysicalMemory /format:table

echo ==========================================
echo 2. GPU & VRAM (Cek juga dxdiag / GPU-Z)
echo ==========================================
wmic path win32_videocontroller get Name,AdapterRAM,DriverVersion,DriverDate /format:table

echo ==========================================
echo 3. DISK / STORAGE
echo ==========================================
wmic diskdrive get Model,Size,Status /format:table

echo ==========================================
echo 4. NETWORK / LAN & WIFI
echo ==========================================
wmic nic where "NetEnabled=true" get Name,NetConnectionStatus,Speed /format:table

echo ==========================================
echo 5. SYSTEM UPTIME
echo ==========================================
systeminfo | findstr /B /C:"System Boot Time"

echo.
echo Selesai. Lanjut tes game + pantau suhu/artefak/PSU.
pause
