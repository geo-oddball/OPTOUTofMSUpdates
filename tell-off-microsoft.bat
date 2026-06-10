@echo off
:: Check for administrative privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Current permissions inadequate. Re-running as Administrator...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo Stopping Windows Update Services...
net stop wuauserv /y
net stop bits /y
net stop cryptSvc /y
net stop msiserver /y

if exist "C:\Windows\SoftwareDistribution" (
    rd /s /q "C:\Windows\SoftwareDistribution"
)

takeown /f "%WINDIR%\System32\UsoClient.exe" /a >nul 2>&1
icacls "%WINDIR%\System32\UsoClient.exe" /inheritance:r /grant:r Administrators:RX /grant:r system:RX >nul 2>&1

echo Disabling Restart For Windows Update Services...
sc config wuauserv start= disabled
sc config bits start= disabled

echo SCREW YOU MICROSOFT!.
pause