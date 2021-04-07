@ECHO OFF

call ..\ver

set SPForthProject=release

rc_pre.exe templ\tray.rc tray.rc

call brc.cmd -r tray.rc -fotray.res

del tray.rc

if exist tray.res fres tray.res

rem kill tray.exe
DEL tray.exe

call spf tray.f

if exist tray.exe copy tray.exe ..