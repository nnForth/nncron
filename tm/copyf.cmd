@echo off
copy res\*.txt ..\release\res\
copy res\*.txt ..\res\
copy res\*.txt e:\bin\nncron\res

copy tm.exe ..\release
copy tm.exe ..
copy tm.exe e:\bin\nncron
