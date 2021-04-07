@echo off
kill -f tm.exe
call ..\ver
set SPForthProject=debug
..\..\spf\spf375.exe tm.f
call copyf1.cmd