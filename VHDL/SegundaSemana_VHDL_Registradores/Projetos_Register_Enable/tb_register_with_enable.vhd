-- Testbench para Registrador com Enable
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_register_with_enable is
end tb_register_with_enable;

architecture Behavioral of tb_register_with_enable is
    constant WIDTH : integer := 8;
    
    component register_with_enable
        generic(WIDTH : integer := 8);
        port(
            clk         : in  STD_LOGIC;
            async_reset : in  STD_LOGIC;
            sync_reset  : in  STD_LOGIC;
            enable      : in  STD_LOGIC;
            data_in     : in  STD_LOGIC_VECTOR(WIDTH-1 downto 0);
            data_out    : out STD_LOGIC_VECTOR(WIDTH-1 downto 0)
        );
    end component;
    
    signal clk_tb         : STD_LOGIC := '0';
    signal async_reset_tb : STD_LOGIC;
    signal sync_reset_tb  : STD_LOGIC;
    signal enable_tb      : STD_LOGIC;
    signal data_in_tb     : STD_LOGIC_VECTOR(WIDTH-1 downto 0);
    signal data_out_tb    : STD_LOGIC_VECTOR(WIDTH-1 downto 0);
    
    constant clock_period : time := 10 ns;
    
begin
    uut: register_with_enable 
        generic map(WIDTH => WIDTH)
        port map (
            clk => clk_tb,
            async_reset => async_reset_tb,
            sync_reset => sync_reset_tb,
            enable => enable_tb,
            data_in => data_in_tb,
            data_out => data_out_tb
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
        -- Reset assíncrono inicial
        async_reset_tb <= '1';
        sync_reset_tb <= '0';
        enable_tb <= '1';
        data_in_tb <= "00000000";
        wait for 20 ns;
        
        async_reset_tb <= '0';
        wait for 10 ns;
        
        -- Testa operação normal com enable
        data_in_tb <= "10101010";
        wait for clock_period;
        
        data_in_tb <= "11110000";
        wait for clock_period;
        
        -- Testa com enable desabilitado
        enable_tb <= '0';
        data_in_tb <= "00001111";
        wait for clock_period;
        
        -- Reabilita enable
        enable_tb <= '1';
        wait for clock_period;
        
        -- Testa reset síncrono
        sync_reset_tb <= '1';
        wait for clock_period;
        
        sync_reset_tb <= '0';
        data_in_tb <= "11001100";
        wait for clock_period;
        
        -- Testa reset assíncrono durante operação
        data_in_tb <= "10011001";
        wait for clock_period/2;
        async_reset_tb <= '1';
        wait for clock_period;
        async_reset_tb <= '0';
        
        wait for 20 ns;
        wait;
    end process;
end Behavioral;
