-- Testbench da máquina de estados Moore (FSM)
library IEEE;
use IEEE.std_logic_1164.all;

entity tb_fsm_moore is
end tb_fsm_moore;

architecture test of tb_fsm_moore is
    signal clk_tb, rst_tb, btn_tb, led_tb : std_logic;

    component fsm_moore
        port (
            clk   : in std_logic;
            rst   : in std_logic;
            btn   : in std_logic;
            led   : out std_logic
        );
    end component;
begin
    uut: fsm_moore port map (
        clk => clk_tb,
        rst => rst_tb,
        btn => btn_tb,
        led => led_tb
    );

    -- Clock: 10ns ciclo
    clk_process: process
    begin
        while true loop
            clk_tb <= '0'; wait for 5 ns;
            clk_tb <= '1'; wait for 5 ns;
        end loop;
    end process;

    -- Estímulo de entrada
    stim_proc: process
    begin
        rst_tb <= '1'; btn_tb <= '0'; wait for 15 ns;
        rst_tb <= '0';

        -- Transição: IDLE → RUN
        btn_tb <= '1'; wait for 20 ns;
        btn_tb <= '0'; wait for 20 ns;

        -- Transição: RUN → STOP
        btn_tb <= '1'; wait for 20 ns;
        btn_tb <= '0'; wait for 20 ns;

        -- Transição: STOP → IDLE
        btn_tb <= '1'; wait for 20 ns;
        wait;
    end process;
end test;
