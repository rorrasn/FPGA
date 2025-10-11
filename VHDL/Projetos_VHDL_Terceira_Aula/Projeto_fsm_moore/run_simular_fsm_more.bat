@echo off

ghdl -a fsm_moore.vhd
ghdl -a tb_fsm_moore.vhd
ghdl -e tb_fsm_moore
ghdl -r tb_fsm_moore --wave=fsm.ghw --stop-time=200ns

gtkwave fsm.ghw

del *.cf

pause