@echo off
ntpvcon | grep windbg.*nncron | gawk "{ print $1 }" >%TMP%\nncrond.pid
FOR /F %%i IN (%TMP%\nncrond.pid) DO kill -f %%i