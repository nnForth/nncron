@echo off
if not "%1"=="" goto several
net stop nncrond
sleep 5
net start nncrond
rem start spf
exit

:several
set cnt=%1
:loop
net stop nncrond
sleep 5
net start nncrond
set /a cnt=%cnt%-1
if not %cnt%==0 goto loop

:exit
exit

