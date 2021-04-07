@echo off

set FTPPUT=%WIN%\NcFTP\ncftpput.exe
set DEST=htdocs/

echo put history to server

%FTPPUT% -u nncron38 -p %NNFTP% ftp.nncron.ru %DEST% %HOME%/src/cron/release/doc/history.txt

:exit