@echo off
:loop
for /f "tokens=1 delims= " %%i in ('call pid.cmd') do set pid=%%i
if "%pid%"=="" goto skip
time /t >>pv.log
ntpvcon %pid% | egrep "Working|Virtual|Pagefile" >>pv.log
:skip
delay 60
goto loop