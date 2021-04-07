@ECHO OFF

call ..\ver

set SPForthProject=debug

rc_pre.exe templ\tray.rc tray.rc

call brc.cmd -d_DEBUG -r tray.rc -fotray.res

del tray.rc

if exist tray.res fres tray.res

kill -f tray.exe
DEL tray.exe

call spf tray.f

if exist tray.exe copy tray.exe .. && start tray.exe CrashTest
