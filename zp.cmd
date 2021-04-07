@echo off
pushd release
del nncron1.zip
zip -r nncron1.zip *.* -x *.zip
copy nncron1.zip E:\home\nick\inet\virtualave.net\progs
copy nncron1.zip ..
popd
zp.cmd
zp.cmd
