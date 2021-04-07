@echo off
call ..\ver
set SPForthProject=release

..\..\spf\spf375.exe tm.f

call copyf.cmd