@ECHO OFF

call ver

set SPForthProject=debug

..\tools\rc_pre.exe templ\nncron.rc nncron.rc

call brc.cmd -d_DEBUG -r nncron.rc -fonncron.res

..\tools\fres.exe nncron.res

rem call k1.cmd
rem net stop NNCronD
nncrond.exe -stop

rem sleep 3

DEL nncrond.exe

rem call spf NNCRON.F
%HOME%\src\spf\spf385.exe nncron.f

if not exist nncrond.exe goto exit

rem net start NNCronD
rem start windbg -c "g" nncrond.exe -ns

:exit