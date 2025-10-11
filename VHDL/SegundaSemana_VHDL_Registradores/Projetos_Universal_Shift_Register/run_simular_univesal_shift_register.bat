@echo off
echo ========================================
echo Compilando os arquivos VHDL com GHDL...
echo ========================================
ghdl -a universal_shift_register.vhd
ghdl -a tb_universal_shift.vhd

echo ========================================
echo Elaborando o testbench...
echo ========================================
ghdl -e tb_universal_shift

echo ========================================
echo Executando simulação...
echo ========================================
ghdl -r tb_universal_shift --vcd=universal_shift.vcd --stop-time=200ns

echo ========================================
echo Abrindo GTKWave...
echo ========================================
gtkwave universal_shift.vcd

del *.cf
pause