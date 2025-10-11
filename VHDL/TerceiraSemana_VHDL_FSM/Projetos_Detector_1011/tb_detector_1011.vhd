library ieee;
use ieee.std_logic_1164.all;

entity tb_detector_1011 is
end entity;

architecture behavior of tb_detector_1011 is
    signal clk, reset, X, Z : std_logic;
begin

    uut: entity work.detector_1011
        port map (
            clk   => clk,
            reset => reset,
            X     => X,
            Z     => Z
        );

    -- Clock 20 ns (50 MHz)
    clk_process: process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
    end process;

    -- Estímulos
    stim_proc: process
    begin
        -- Inicialização
        reset <= '1';
        X <= '0';
        wait for 25 ns;
        reset <= '0';

        -- Envia sequência: 1 0 1 1 → deve detectar
        X <= '1'; wait for 20 ns;
        X <= '0'; wait for 20 ns;
        X <= '1'; wait for 20 ns;
        X <= '1'; wait for 20 ns;

        -- Envia sequência errada: 1 1 0
        X <= '1'; wait for 20 ns;
        X <= '1'; wait for 20 ns;
        X <= '0'; wait for 20 ns;

        -- Nova sequência válida: 1 0 1 1
        X <= '1'; wait for 20 ns;
        X <= '0'; wait for 20 ns;
        X <= '1'; wait for 20 ns;
        X <= '1'; wait for 20 ns;

        wait;
    end process;

end architecture;
