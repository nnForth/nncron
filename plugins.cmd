@echo off
rem PLUGINS
copy         %HOME%\src\SPF\~nn\lib\net\http.spf     release\plugins
copy     %HOME%\src\SPF\~nn\lib\win\sys\process.spf  release\plugins
copy %HOME%\src\SPF\~nn\lib\win\windows\procwin.spf  release\plugins
rem copy     %HOME%\src\SPF\~nn\lib\win\sec\sid.spf      release\plugins
copy                            plugins\system.spf   release\plugins
copy                            plugins\tools.spf    release\plugins
copy             %HOME%\src\SPF\~nn\lib\time.spf     release\plugins
copy         %HOME%\src\SPF\~nn\lib\net\timesync.spf release\plugins
copy     %HOME%\src\SPF\~nn\lib\win\sys\wakeup.spf   release\plugins
copy    %HOME%\src\SPF\~nn\lib\win\tray\win2tray.spf release\plugins
copy %HOME%\src\SPF\~nn\lib\win\windows\windows.spf  release\plugins
copy                            plugins\winlirc.spf  release\plugins
copy                            plugins\net.spf      release\plugins

copy /y release\plugins\*.* plugins

rem copy /y release\plugins\*.* %BIN%\nncron\plugins
