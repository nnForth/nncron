@echo off

goto next1

if "%COMPUTERNAME%"=="ADMIN" goto next1
start/wait %HOME%\src\cron\nncrond.exe ONLINE? HALT
if %ERRORLEVEL%==0 goto exit

:next1
set FTPPUT=%WIN%\NcFTP\ncftpput.exe
set DEST=htdocs/download/plugins

echo put plugins to server

%FTPPUT% -u nncron38 -p %NNFTP% ftp.nncron.ru %DEST% %HOME%/src/cron/release/plugins/*.spf

:exit