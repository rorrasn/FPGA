library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity TB_Registrador_8bit is
end TB_Registrador_8bit;

architecture test of TB_Registrador_8bit is
    signal D   : STD_LOGIC_VECTOR(7 downto 0);
    signal CLK : STD_LOGIC := '0';
    signal Q   : STD_LOGIC_VECTOR(7 downto 0);
    signal Qn  : STD_LOGIC_VECTOR(7 downto 0);
begin
    -- Instância do registrador de 8 bits
    uut: entity work.Registrador_8bit
        port map (
            D   => D,
            CLK => CLK,
            Q   => Q,
            Qn  => Qn
        );

    -- Gerador de clock (período = 20 ns)
    clk_process: process
    begin
        while true loop
            CLK <= '0'; wait for 5 ns;
            CLK <= '1'; wait for 5 ns;
        end loop;
    end process;

    -- Estímulos de entrada
    stim_proc: process
    begin
        -- Aplica diferentes valores em D
        wait for 5 ns;              

        D <= "10101010";  
        wait for 10 ns;             
        
        D <= "11110000";
        wait for 10 ns;
        
        D <= "00001111";
        wait for 10 ns;
        
        D <= "11001100";
        wait for 10 ns;
        
        -- encerra simulação automaticamente
        wait;
    end process;
end test;
