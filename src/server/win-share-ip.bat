@echo off
mode set rows=2
mode set cols=20
color 2a

echo "Sending IP jam at 1576..."
set RECEIVER=jam
set PORT=1576

for /f "tokens=2 delims=:" %%A in ('ipconfig ^| findstr /C:"IPv4 Address"') do (
    set MYIP=%%A
    goto send
)

:send
set MYIP=%MYIP: =%
echo %MYIP% | ncat %RECEIVER% %PORT%
echo "sent"