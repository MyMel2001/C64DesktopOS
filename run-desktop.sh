tr 'A-Z' 'a-z' < desktop.bas | tr -d '\r' > clean.bas
petcat -w2 -o desktop.prg -- clean.bas
petcat -2 desktop.prg
c1541 -format "desktop,01" d64 work.d64 -attach work.d64 -write desktop.prg desktop
x64sc -autostart work.d64:desktop
