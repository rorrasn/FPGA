@echo off
echo ========================================
echo Compilando os arquivos VHDL com GHDL...
echo ========================================
ghdl -a register_with_enable.vhd
ghdl -a tb_register_with_enable.vhd

echo ========================================
echo Elaborando o testbench...
echo ========================================
ghdl -e tb_register_with_enable

echo ========================================
echo Executando simulação...
echo ========================================
ghdl -r tb_register_with_enable --vcd=register_with_enable.vcd --stop-time=200ns

echo ========================================
echo Abrindo GTKWave...
echo ========================================
gtkwave register_with_enable.vcd

del *.cf
pause