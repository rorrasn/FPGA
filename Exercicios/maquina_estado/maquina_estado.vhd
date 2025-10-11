library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity maquina_estado is
port (
clk               : in  std_logic;
rst_n             : in  std_logic;   -- reset assíncrono ativo-baixo
sensor            : in  std_logic;
fechar_manual     : in  std_logic;
fim_curso_aberta  : in  std_logic;
fim_curso_fechada : in  std_logic;
motor_abrir       : out std_logic;
motor_fechar      : out std_logic
);
end maquina_estado;

architecture behavioral of maquina_estado is
type state_type is (FECHADA, ABRINDO, ABERTA, FECHANDO);
signal state, next_state : state_type;

-- temporizador para o estado ABERTA
signal timer       : unsigned(23 downto 0) := (others => '0'); -- largura do contador
constant T_ABERTA  : unsigned(23 downto 0) := to_unsigned(5_000_000, 24); 
-- ajuste: aqui equivale a 0,1s em clock de 50 MHz


begin
-- Registrador de estado + contador
process(clk)
begin
if rising_edge(clk) then
state <= next_state;



        -- Controle do timer no estado ABERTA
        if state = ABERTA then
            if sensor = '1' then
                timer <= (others => '0'); -- reinicia se houver presença
            elsif timer < T_ABERTA then
                timer <= timer + 1;       -- conta até T_ABERTA
            end if;
        else
            timer <= (others => '0');     -- reset fora de ABERTA
        end if;
    end if;
end process;



-- Lógica de transição
process(state, sensor, fim_curso_aberta, fim_curso_fechada, fechar_manual, timer)
begin
    case state is
        when FECHADA =>
            if sensor = '1' then
                next_state <= ABRINDO;
            else
                next_state <= FECHADA;
            end if;

        when ABRINDO =>
            if fim_curso_aberta = '1' then
                next_state <= ABERTA;
            else
                next_state <= ABRINDO;
            end if;

        when ABERTA =>
            if fechar_manual = '1' then
                next_state <= FECHANDO;
            elsif (timer = T_ABERTA and sensor = '0') then
                next_state <= FECHANDO;
            else
                next_state <= ABERTA;
            end if;

        when FECHANDO =>
            if fim_curso_fechada = '1' then
                next_state <= FECHADA;
            else
                next_state <= FECHANDO;
            end if;
    end case;
end process;

-- Lógica de saída (Moore: só depende do estado)
process(state)
begin
    case state is
        when FECHADA =>
            motor_abrir  <= '0';
            motor_fechar <= '0';

        when ABRINDO =>
            motor_abrir  <= '1';
            motor_fechar <= '0';

        when ABERTA =>
            motor_abrir  <= '0';
            motor_fechar <= '0';

        when FECHANDO =>
            motor_abrir  <= '0';
            motor_fechar <= '1';
    end case;
end process;

end behavioral;
