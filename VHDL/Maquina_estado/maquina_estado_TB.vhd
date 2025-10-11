library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity maquina_estado_TB is
end entity;

architecture sim of maquina_estado_TB is
-- sinais do DUT (Device Under Test)
signal clk               : std_logic := '0';
signal rst_n             : std_logic := '0';
signal sensor            : std_logic := '0';
signal fechar_manual     : std_logic := '0';
signal fim_curso_aberta  : std_logic := '0';
signal fim_curso_fechada : std_logic := '0';
signal motor_abrir       : std_logic;
signal motor_fechar      : std_logic;


-- clock período
constant CLK_PERIOD : time := 20 ns; -- 50 MHz

begin
-- instanciação do DUT
uut: entity work.maquina_estado
port map (
clk               => clk,
rst_n             => rst_n,
sensor            => sensor,
fechar_manual     => fechar_manual,
fim_curso_aberta  => fim_curso_aberta,
fim_curso_fechada => fim_curso_fechada,
motor_abrir       => motor_abrir,
motor_fechar      => motor_fechar
);

-- geração do clock
clk_process : process
begin
    clk <= '0';
    wait for CLK_PERIOD/2;
    clk <= '1';
    wait for CLK_PERIOD/2;
end process;

-- estímulos
stim_proc: process
begin

    -- Pessoa detectada -> porta deve abrir
    sensor <= '1';
    wait for 200 ns;
    sensor <= '0';

    -- Simula fim de curso aberta
    fim_curso_aberta <= '1';
    wait for 40 ns;
    fim_curso_aberta <= '0';

    -- Porta fica aberta... aguarda T_ABERTA (na simulação é pequeno)
    wait for 20 ms;  -- aguardar tempo do timer expirar

    -- Agora fim de curso fechada, simulando fechamento completo
    fim_curso_fechada <= '1';
    wait for 40 ns;
    fim_curso_fechada <= '0';

    -- Nova presença detectada, porta abre de novo
    wait for 200 ns;
    sensor <= '1';
    wait for 200 ns;
    sensor <= '0';
    fim_curso_aberta <= '1';
    wait for 40 ns;
    fim_curso_aberta <= '0';

    -- Agora fecha manualmente antes do tempo
    wait for 500 ns;
    fechar_manual <= '1';
    wait for 40 ns;
    fechar_manual <= '0';
    fim_curso_fechada <= '1';
    wait for 40 ns;
    fim_curso_fechada <= '0';

    -- fim da simulação
    wait for 2 ms;
    --assert false report "Fim da simulação" severity failure;
end process;

end architecture;
