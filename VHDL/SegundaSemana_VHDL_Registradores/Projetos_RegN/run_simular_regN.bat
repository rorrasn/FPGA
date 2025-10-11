@echo off
echo ========================================
echo Compilando os arquivos VHDL com GHDL...
echo ========================================
ghdl -a regN.vhd
ghdl -a tb_regN.vhd

echo ========================================
echo Elaborando o testbench...
echo ========================================
ghdl -e tb_regN

echo ========================================
echo Executando simulação...
echo ========================================
ghdl -r tb_regN --vcd=regN.vcd --stop-time=200ns

echo ========================================
echo Abrindo GTKWave...
echo ========================================
gtkwave regN.vcd


del *.cf
pause