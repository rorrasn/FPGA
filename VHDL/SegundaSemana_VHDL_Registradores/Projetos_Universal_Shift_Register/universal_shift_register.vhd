-- Shift Register Universal
-- Baseado em: EEE Poriyaan VHDL Tutorials
library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity universal_shift_register is
    generic(N : integer := 8);
    port(
        clk      : in  STD_LOGIC;
        reset    : in  STD_LOGIC;
        s        : in  STD_LOGIC_VECTOR(1 downto 0);  -- Seleção de modo
        a        : in  STD_LOGIC_VECTOR(N-1 downto 0); -- Entrada paralela
        left_in  : in  STD_LOGIC;                      -- Entrada serial esquerda
        right_in : in  STD_LOGIC;                      -- Entrada serial direita
        q        : out STD_LOGIC_VECTOR(N-1 downto 0)  -- Saída paralela
    );
end universal_shift_register;

architecture rtl of universal_shift_register is
    signal reg : STD_LOGIC_VECTOR(N-1 downto 0);
begin
    process(clk, reset)
    begin
        if reset = '1' then
            reg <= (others => '0');
        elsif rising_edge(clk) then
            case s is
                when "00" => null;                              -- Sem operação
                when "01" => reg <= right_in & reg(N-1 downto 1); -- Desloca direita
                when "10" => reg <= reg(N-2 downto 0) & left_in;  -- Desloca esquerda
                when "11" => reg <= a;                          -- Carregamento paralelo
                when others => null;
            end case;
        end if;
    end process;
    
    q <= reg;
end rtl;
