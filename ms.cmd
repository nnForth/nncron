@ECHO OFF
stopscm -h mailsrv -s nnCron
sleep 3
copy nncron%1.exe \\mailsrv\e$\win\eserv2\nncron.exe
startscm -h mailsrv -s nnCron
