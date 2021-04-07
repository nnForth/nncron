@ECHO OFF
call ver
%HOME%\src\tools\rc_pre.exe templ\nncron.nsi.txt install\nncron.nsi
pushd install
del nncron%ver%.exe
call m.cmd >nsis.log 2>&1
if not exist nncron%ver%.exe echo ERROR building && goto nsis_error
nncron%ver%.exe

:nsis_error