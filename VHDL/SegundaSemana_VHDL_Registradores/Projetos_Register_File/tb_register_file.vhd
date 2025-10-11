library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_register_file is
end tb_register_file;

architecture Behavioral of tb_register_file is

    -- Componente sob teste
    component register_file
        port(
            clk        : in  STD_LOGIC;
            we         : in  STD_LOGIC;
            ra1, ra2   : in  STD_LOGIC_VECTOR(2 downto 0);
            wa         : in  STD_LOGIC_VECTOR(2 downto 0);
            wd         : in  STD_LOGIC_VECTOR(7 downto 0);
            rd1, rd2   : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;
    
    -- Sinais de teste
    signal clk_tb        : STD_LOGIC := '0';
    signal we_tb         : STD_LOGIC := '0';
    signal ra1_tb, ra2_tb : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal wa_tb         : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal wd_tb         : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal rd1_tb, rd2_tb : STD_LOGIC_VECTOR(7 downto 0);
    
    constant clock_period : time := 10 ns;

begin

    -- Instancia o DUT
    uut: register_file
        port map (
            clk  => clk_tb,
            we   => we_tb,
            ra1  => ra1_tb,
            ra2  => ra2_tb,
            wa   => wa_tb,
            wd   => wd_tb,
            rd1  => rd1_tb,
            rd2  => rd2_tb
        );

    -- Clock process com atraso de 5 ns para estabilização dos sinais
    clock_process: process
    begin
        wait for 5 ns;  -- Aguarda sinais se estabilizarem
        while now < 200 ns loop
            clk_tb <= '0';
            wait for clock_period / 2;
            clk_tb <= '1';
            wait for clock_period / 2;
        end loop;
        wait;
    end process;

    -- Estímulos
    stim_proc: process
    begin
        -- Inicialização dos sinais (valores definidos desde o início)
        we_tb   <= '0';
        ra1_tb  <= "000";
        ra2_tb  <= "000";
        wa_tb   <= "000";
        wd_tb   <= (others => '0');

        wait for 20 ns;

        -- Escrita em registradores
        we_tb <= '1';

        -- Registrador 0
        wa_tb <= "000";
        wd_tb <= "10101010";
        wait for clock_period;

        -- Registrador 1
        wa_tb <= "001";
        wd_tb <= "11110000";
        wait for clock_period;

        -- Registrador 2
        wa_tb <= "010";
        wd_tb <= "00001111";
        wait for clock_period;

        -- Desativa escrita e realiza leituras
        we_tb <= '0';

        -- Leitura de registradores 0 e 1
        ra1_tb <= "000";
        ra2_tb <= "001";
        wait for 20 ns;

        -- Leitura de registradores 1 e 2
        ra1_tb <= "001";
        ra2_tb <= "010";
        wait for 20 ns;

        -- Escrita e leitura simultânea no registrador 3
        we_tb <= '1';
        wa_tb <= "011";
        wd_tb <= "11001100";
        ra1_tb <= "011";  -- Leitura enquanto escreve no mesmo registrador
        wait for clock_period;

        we_tb <= '0';
        wait for 20 ns;

        wait;
    end process;

end Behavioral;
