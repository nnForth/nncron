@echo off
nnbackup dump 0 -i . -o backup -s -m *.f,*.txt,*.ini,*.hh?,*.htm* -x backup\*,tmp\*,tm\backup\*
rem nnbackup -i . -o e:\home\src\cron\backup -n 9 -x *.exe,*.dll,*.out,*.zip