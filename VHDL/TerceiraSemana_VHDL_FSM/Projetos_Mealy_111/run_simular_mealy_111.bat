@echo off
echo ========================================
echo Compilando os arquivos VHDL com GHDL...
echo ========================================
ghdl -a mealy_111.vhd
ghdl -a tb_mealy_111.vhd

echo ========================================
echo Elaborando o testbench...
echo ========================================
ghdl -e tb_mealy_111

echo ========================================
echo Executando simulação...
echo ========================================
ghdl -r tb_mealy_111 --vcd=mealy_111.vcd --stop-time=500ns

echo ========================================
echo Abrindo GTKWave...
echo ========================================
gtkwave mealy_111.vcd

del *.cf
pause