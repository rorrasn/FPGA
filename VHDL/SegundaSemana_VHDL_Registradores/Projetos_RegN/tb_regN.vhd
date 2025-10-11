-- Testbench para Registrador Genérico
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_regN is
end tb_regN;

architecture Behavioral of tb_regN is
    constant WIDTH : integer := 8;  -- Teste com 8 bits
    
    component regN
        generic(N : integer := 16);
        port(
            D       : in  STD_LOGIC_VECTOR(N-1 downto 0);
            Resetn  : in  STD_LOGIC;
            Clock   : in  STD_LOGIC;
            Enable  : in  STD_LOGIC;
            Q       : out STD_LOGIC_VECTOR(N-1 downto 0)
        );
    end component;
    
    signal D_tb      : STD_LOGIC_VECTOR(WIDTH-1 downto 0);
    signal Resetn_tb : STD_LOGIC;
    signal Clock_tb  : STD_LOGIC := '0';
    signal Enable_tb : STD_LOGIC;
    signal Q_tb      : STD_LOGIC_VECTOR(WIDTH-1 downto 0);
    
    constant clock_period : time := 10 ns;
    
begin
    uut: regN 
        generic map(N => WIDTH)
        port map (
            D => D_tb,
            Resetn => Resetn_tb,
            Clock => Clock_tb,
            Enable => Enable_tb,
            Q => Q_tb
        );
    
    clock_process: process
    begin
        Clock_tb <= '0';
        wait for clock_period/2;
        Clock_tb <= '1';
        wait for clock_period/2;
    end process;
    
    stim_proc: process
    begin
        -- Reset inicial
        Resetn_tb <= '0';
        Enable_tb <= '1';
        D_tb <= (others => '0');
        wait for 20 ns;
        
        Resetn_tb <= '1';
        wait for 10 ns;
        
        -- Testa com enable ativo
        D_tb <= "10101010";
        wait for 20 ns;
        
        -- Testa com enable inativo
        Enable_tb <= '0';
        D_tb <= "11111111";
        wait for 20 ns;
        
        -- Reativa enable
        Enable_tb <= '1';
        wait for 20 ns;
        
        wait;
    end process;
end Behavioral;
