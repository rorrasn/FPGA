-- Testbench para Ring Counter Genérico
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_ring_counter is
end tb_ring_counter;

architecture Behavioral of tb_ring_counter is
    constant WIDTH : integer := 4;
    component ring_counter
        generic(N : integer := 4);
        port(
            clk   : in  STD_LOGIC;
            reset : in  STD_LOGIC;
            q     : out STD_LOGIC_VECTOR(N-1 downto 0)
        );
    end component;

    signal clk_tb   : STD_LOGIC := '0';
    signal reset_tb : STD_LOGIC;
    signal q_tb     : STD_LOGIC_VECTOR(WIDTH-1 downto 0);

    constant clk_period : time := 10 ns;
begin
    uut: ring_counter
        generic map(N => WIDTH)
        port map(
            clk   => clk_tb,
            reset => reset_tb,
            q     => q_tb
        );

    -- Geração de clock
    clock_proc: process
    begin
        clk_tb <= '0'; wait for clk_period/2;
        clk_tb <= '1'; wait for clk_period/2;
    end process;

    -- Estímulos
    stim_proc: process
    begin
        -- Reset inicial
        reset_tb <= '1'; wait for 20 ns;
        reset_tb <= '0'; wait for 50 ns;

        -- Permite valores circularmente
        wait for 100 ns;
        wait;
    end process;
end Behavioral;
