-- Testbench para Universal Shift Register
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_universal_shift is
end tb_universal_shift;

architecture Behavioral of tb_universal_shift is
    constant WIDTH : integer := 4;
    
    component universal_shift_register
        generic(N : integer := 8);
        port(
            clk      : in  STD_LOGIC;
            reset    : in  STD_LOGIC;
            s        : in  STD_LOGIC_VECTOR(1 downto 0);
            a        : in  STD_LOGIC_VECTOR(N-1 downto 0);
            left_in  : in  STD_LOGIC;
            right_in : in  STD_LOGIC;
            q        : out STD_LOGIC_VECTOR(N-1 downto 0)
        );
    end component;
    
    signal clk_tb      : STD_LOGIC := '0';
    signal reset_tb    : STD_LOGIC;
    signal s_tb        : STD_LOGIC_VECTOR(1 downto 0);
    signal a_tb        : STD_LOGIC_VECTOR(WIDTH-1 downto 0);
    signal left_in_tb  : STD_LOGIC;
    signal right_in_tb : STD_LOGIC;
    signal q_tb        : STD_LOGIC_VECTOR(WIDTH-1 downto 0);
    
    constant clock_period : time := 10 ns;
    
begin
    uut: universal_shift_register 
        generic map(N => WIDTH)
        port map (
            clk => clk_tb,
            reset => reset_tb,
            s => s_tb,
            a => a_tb,
            left_in => left_in_tb,
            right_in => right_in_tb,
            q => q_tb
        );
    
    clock_process: process
    begin
        clk_tb <= '0';
        wait for clock_period/2;
        clk_tb <= '1';
        wait for clock_period/2;
    end process;
    
    stim_proc: process
    begin
        -- Reset inicial
        reset_tb <= '1';
        s_tb <= "00";
        a_tb <= "0000";
        left_in_tb <= '0';
        right_in_tb <= '0';
        wait for 20 ns;
        
        reset_tb <= '0';
        wait for 10 ns;
        
        -- Carregamento paralelo
        s_tb <= "11";
        a_tb <= "1010";
        wait for clock_period;
        
        -- Sem operação
        s_tb <= "00";
        wait for 20 ns;
        
        -- Desloca direita
        s_tb <= "01";
        right_in_tb <= '1';
        wait for 20 ns;
        
        right_in_tb <= '0';
        wait for 20 ns;
        
        -- Desloca esquerda
        s_tb <= "10";
        left_in_tb <= '1';
        wait for 30 ns;
        
        wait;
    end process;
end Behavioral;
