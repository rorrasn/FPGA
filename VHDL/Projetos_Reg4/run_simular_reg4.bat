@echo off
echo ========================================
echo Compilando os arquivos VHDL com GHDL...
echo ========================================
ghdl -a reg4.vhd
ghdl -a tb_reg4.vhd

echo ========================================
echo Elaborando o testbench...
echo ========================================
ghdl -e tb_reg4

echo ========================================
echo Executando simulação...
echo ========================================
ghdl -r tb_reg4 --vcd=reg4.vcd --stop-time=200ns

echo ========================================
echo Abrindo GTKWave...
echo ========================================
gtkwave reg4.vcd


del *.cf
pause