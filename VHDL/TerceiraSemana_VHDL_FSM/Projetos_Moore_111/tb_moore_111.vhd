library ieee;
use ieee.std_logic_1164.all;

entity tb_moore_111 is
end tb_moore_111;

architecture test of tb_moore_111 is
    signal clk   : std_logic := '0';
    signal reset : std_logic := '1';
    signal din   : std_logic := '0';
    signal dout  : std_logic;

    component moore_111
        port(
            clk   : in std_logic;
            reset : in std_logic;
            din   : in std_logic;
            dout  : out std_logic
        );
    end component;

begin
    uut: moore_111 port map(clk, reset, din, dout);

    clk_process: process
    begin
        while true loop
            clk <= '0'; wait for 10 ns;
            clk <= '1'; wait for 10 ns;
        end loop;
    end process;

    stim_proc: process
    begin
        reset <= '1'; wait for 25 ns;
        reset <= '0'; wait for 20 ns;

        -- Envia bits para formar a sequência "111"
        din <= '1'; wait for 20 ns;
        din <= '1'; wait for 20 ns;
        din <= '1'; wait for 20 ns;

        -- aguarda para observar saída
        wait for 40 ns;

        -- Envia bits adicionais para teste
        din <= '0'; wait for 20 ns;
        din <= '1'; wait for 20 ns;
        din <= '1'; wait for 20 ns;
        din <= '1'; wait for 20 ns;

        wait;
    end process;
end test;
