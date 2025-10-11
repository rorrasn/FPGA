@echo off
echo ========================================
echo Compilando os arquivos VHDL com GHDL...
echo ========================================
ghdl -a moore_111.vhd
ghdl -a tb_moore_111.vhd

echo ========================================
echo Elaborando o testbench...
echo ========================================
ghdl -e tb_moore_111

echo ========================================
echo Executando simulação...
echo ========================================
ghdl -r tb_moore_111 --vcd=moore_111.vcd --stop-time=500ns

echo ========================================
echo Abrindo GTKWave...
echo ========================================
gtkwave moore_111.vcd

del *.cf
pause