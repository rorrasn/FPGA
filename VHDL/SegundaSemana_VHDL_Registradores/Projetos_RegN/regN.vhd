-- Registrador Genérico N-bits
-- Baseado em: VHDL: Programming by Example (Douglas Perry)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity regN is
    generic(N : integer := 16);  -- Parâmetro genérico
    port(
        D       : in  STD_LOGIC_VECTOR(N-1 downto 0);
        Resetn  : in  STD_LOGIC;
        Clock   : in  STD_LOGIC;
        Enable  : in  STD_LOGIC;
        Q       : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
end regN;

architecture Behavioral of regN is
begin
    process(Resetn, Clock)
    begin
        if Resetn = '0' then
            Q <= (others => '0');
        elsif rising_edge(Clock) then
            if Enable = '1' then
                Q <= D;
            end if;
        end if;
    end process;
end Behavioral;
