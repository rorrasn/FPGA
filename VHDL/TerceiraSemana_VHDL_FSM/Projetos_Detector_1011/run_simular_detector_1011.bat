@echo off
echo ========================================
echo Compilando os arquivos VHDL com GHDL...
echo ========================================
ghdl -a detector_1011.vhd
ghdl -a tb_detector_1011.vhd

echo ========================================
echo Elaborando o testbench...
echo ========================================
ghdl -e tb_detector_1011

echo ========================================
echo Executando simulação...
echo ========================================
ghdl -r tb_detector_1011 --vcd=detector_1011.vcd --stop-time=300ns

echo ========================================
echo Abrindo GTKWave...
echo ========================================
gtkwave detector_1011.vcd

del *.cf
pause