-- Ring Counter Genérico N-bits
-- Baseado em: FPGA4student N-bit Ring Counter Tutorial
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ring_counter is
    generic (N : integer := 4);        -- Número de estágios
    port(
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        q     : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
end ring_counter;

architecture Behavioral of ring_counter is
    signal state, next_state : STD_LOGIC_VECTOR(N-1 downto 0);
begin
    -- Processo sequencial
    process(clk, reset)
    begin
        if reset = '1' then
            -- Estado inicial: apenas o LSB em '1'
            state <= (others => '0');
            state(0) <= '1';
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    -- Lógica combinacional para próximo estado
    process(state)
    begin
        -- Deslocamento circular
        next_state <= state(N-2 downto 0) & state(N-1);
    end process;

    q <= state;
end Behavioral;
