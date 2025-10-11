-- Register File 8x8 (8 registradores de 8 bits)
-- Baseado em: Digital Design and Computer Architecture
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity register_file is
    port(
        clk        : in  STD_LOGIC;
        we         : in  STD_LOGIC;  -- Write Enable
        ra1, ra2   : in  STD_LOGIC_VECTOR(2 downto 0);  -- Read addresses
        wa         : in  STD_LOGIC_VECTOR(2 downto 0);  -- Write address
        wd         : in  STD_LOGIC_VECTOR(7 downto 0);  -- Write data
        rd1, rd2   : out STD_LOGIC_VECTOR(7 downto 0)   -- Read data
    );
end register_file;

architecture Behavioral of register_file is
    type reg_array is array(0 to 7) of STD_LOGIC_VECTOR(7 downto 0);
    signal registers : reg_array := (others => (others => '0'));
begin
    -- Processo de escrita
    process(clk)
    begin
        if rising_edge(clk) then
            if we = '1' then
                registers(to_integer(unsigned(wa))) <= wd;
            end if;
        end if;
    end process;
    
    -- Leitura assíncrona
    rd1 <= registers(to_integer(unsigned(ra1)));
    rd2 <= registers(to_integer(unsigned(ra2)));
end Behavioral;
