@echo off
echo ========================================
echo Compilando os arquivos VHDL com GHDL...
echo ========================================
ghdl -a register_file.vhd
ghdl -a tb_register_file.vhd

echo ========================================
echo Elaborando o testbench...
echo ========================================
ghdl -e tb_register_file

echo ========================================
echo Executando simulação...
echo ========================================
ghdl -r tb_register_file --vcd=register_file.vcd --stop-time=200ns

echo ========================================
echo Abrindo GTKWave...
echo ========================================
gtkwave register_file.vcd

del *.cf
pause