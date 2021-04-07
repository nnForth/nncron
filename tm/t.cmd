@echo off
rem copy spf.ini spf1.ini
rem start tm.exe -pos 0 0 Hint FILE: spf1.ini

call m1
rem start tm.exe EditTask nncron.tab task-to-dial
rem start tm.exe AddTask nncron.tab
rem start tm.exe xReg
rem start tm.exe AddReminder nncron.tab
rem start tm.exe Reminder nncron.tab o hello my dear friend
rem start tm.exe Reminder nncron.tab * hello my dear friend
rem start tm.exe WinSpy

rem start windbg -c "g" tm.exe TaskList

tm.exe TaskList