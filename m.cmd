@ECHO OFF

call %HOME%\src\tools\datetime
call ver

set SPForthProject=release

%HOME%\src\tools\rc_pre.exe templ\nncron.rc nncron.rc
%HOME%\src\tools\rc_pre.exe templ\file_id.diz.txt release\file_id.diz
%HOME%\src\tools\rc_pre.exe templ\nncron.nsi.txt install\nncron.nsi

call brc.cmd -r nncron.rc -fonncron.res

if exist nncron.res %HOME%\src\tools\fres.exe nncron.res

pushd tm
call m.cmd
popd

pushd tray
call m.cmd
popd

rem net stop nncron

DEL nncron.exe

%HOME%\src\spf\spf385.exe nncron.f

if not exist nncron.exe goto nncron_does_not_exist

copy nncron.exe release
copy regexp.dll release
copy psapi.dll release
copy nnguard.exe release
copy nnhook.dll release
copy md5.dll release
copy tray.exe release
copy nncron.exe %BIN%\nncron
copy tray.exe %BIN%\nncron
copy tm.exe %BIN%\nncron

call %HOME%\src\tools\gethelp.cmd %HOME%\src\cron\release\doc help.zip
call %HOME%\src\tools\getreadme.cmd %HOME%\src\cron\release\doc nncron br by chs cz de es fi fr hu lt pt rus it nl pl ro srb-lat ua  
call %HOME%\src\tools\getres.cmd %HOME%\src\cron\release\res nncron Belarussian "Chinese(Simplified)" Czech Dutch Finnish French German Hungarian Italian Lithuanian Portuguese Portuguese-BR Polish Spanish Romanian Serbian-Latin Ukrainian 

start/wait nncron.exe -runfile plugins\Capit.spf release\res\*.txt

call plugins.cmd

copy /Y cmd\*.bat release\

%BIN%\nnBackup\nnbackup.exe ver -n 0 -i release -o install\image\data -s -x *.zip,*.out,txt\nncron.ini,txt\*,nncron.tab,.cvsignore -dx *cvs* -v

copy release\doc\readme.txt install\image\presetup\readme.txt
copy release\txt\license.txt install\image\presetup\

copy release\doc\readme.rus.txt install\image\presetup\readme.rus
copy release\txt\license.rus.txt install\image\presetup\license.rus
copy release\doc\readme.de.txt install\image\presetup\readme.deu
copy release\doc\readme.es.txt install\image\presetup\readme.esp

pushd install
call m.cmd >nsis.log 2>&1
if not exist nncron%ver%.exe echo ERROR building && goto nsis_error

set VERS="%HOME%\src\versions"
if not exist %VERS% mkdir %VERS%
copy nncron%ver%.exe %VERS%\nncron%ver%.exe
copy nncron%ver%.exe %VERS%\nncron1.exe
copy nncron%ver%.exe ..\nncron1.exe
copy nncron.nsi %VERS%\nncron.nsi
popd

call zip nncron_exe nncron.exe

rem %BIN%\nnbackup\nnbackup verz -i install\image\data -o %VERS% -s -x *.chm -n 1
rem move %VERS%\1.zip %VERS%\nncron%ver%.zip

call %HOME%\src\tools\put.cmd nncron
nncron.exe S" http://www.nncron.ru/download/nncron%ver%.exe" CLIPBOARD! 0 HALT
rem call putplugins.cmd
rem call puthistory.cmd

:nncron_does_not_exist
:nsis_error
rem net start nncron

:exit
