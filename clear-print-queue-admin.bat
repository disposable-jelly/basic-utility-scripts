@ECHO OFF
setlocal enabledelayedexpansion

net session >nul 2>&1
if %errorLevel% == 0 (
	goto :clearPrintQueue
) else (
	ECHO Error: Please run script as Administrator
	ECHO.
	goto :endFail
)

:clearPrintQueue

sc stop Spooler >nul 2>&1
for /f %%p in ('dir "C:\Windows\System32\spool\PRINTERS" /b /a-d 2^> nul ^| find /c /v ""') do set spoolCount=%%p
echo Spooler stopped.
echo.
timeout 1 >nul

if !spoolCount! == 0 (
	echo Spool folder empty, skipping.
	echo.
	timeout 1 >nul
	goto :restartSpool
) else (
	del /S /Q "C:\Windows\System32\spool\PRINTERS\*"
	echo.
	timeout 1 >nul
)

:restartSpool
sc start Spooler >nul 2>&1
echo Spooler re-started. Cleared (or attempted to) !spoolCount! items.
echo.

:endFail
cmd /k
