-- Registrador com Enable e Reset Síncrono/Assíncrono
-- Baseado em: Circuit Digest VHDL Tutorials
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity register_with_enable is
    generic(WIDTH : integer := 8);
    port(
        clk         : in  STD_LOGIC;
        async_reset : in  STD_LOGIC;  -- Reset assíncrono
        sync_reset  : in  STD_LOGIC;  -- Reset síncrono
        enable      : in  STD_LOGIC;  -- Enable
        data_in     : in  STD_LOGIC_VECTOR(WIDTH-1 downto 0);
        data_out    : out STD_LOGIC_VECTOR(WIDTH-1 downto 0)
    );
end register_with_enable;

architecture Behavioral of register_with_enable is
    signal reg_data : STD_LOGIC_VECTOR(WIDTH-1 downto 0);
begin
    process(clk, async_reset)
    begin
        if async_reset = '1' then
            reg_data <= (others => '0');
        elsif rising_edge(clk) then
            if sync_reset = '1' then
                reg_data <= (others => '0');
            elsif enable = '1' then
                reg_data <= data_in;
            end if;
        end if;
    end process;
    
    data_out <= reg_data;
end Behavioral;
