@echo off
echo ========================================
echo Compilando os arquivos VHDL com GHDL...
echo ========================================
ghdl -a ring_counter.vhd
ghdl -a tb_ring_counter.vhd

echo ========================================
echo Elaborando o testbench...
echo ========================================
ghdl -e tb_ring_counter

echo ========================================
echo Executando simulação...
echo ========================================
ghdl -r tb_ring_counter --vcd=ring_counter.vcd --stop-time=200ns

echo ========================================
echo Abrindo GTKWave...
echo ========================================
gtkwave ring_counter.vcd

del *.cf
pause