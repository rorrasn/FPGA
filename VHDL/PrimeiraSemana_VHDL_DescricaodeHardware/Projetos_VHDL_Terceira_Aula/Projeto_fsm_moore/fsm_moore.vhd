-- FSM Moore com 3 estados: IDLE, RUN e STOP
library IEEE;
use IEEE.std_logic_1164.all;

entity fsm_moore is
    port (
        clk   : in std_logic;
        rst   : in std_logic;
        btn   : in std_logic;         -- botão para trocar estado
        led   : out std_logic         -- saída do LED depende do estado atual
    );
end fsm_moore;

architecture behavioral of fsm_moore is
    type state_type is (IDLE, RUN, STOP);           -- definição dos estados
    signal state, next_state : state_type;
begin
    -- Processamento síncrono: transição de estado
    process(clk, rst)
    begin
        if rst = '1' then
            state <= IDLE;                         -- estado inicial
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    -- Lógica de transição de estados
    process(state, btn)
    begin
        case state is
            when IDLE =>
                if btn = '1' then
                    next_state <= RUN;
                else
                    next_state <= IDLE;
                end if;

            when RUN =>
                if btn = '1' then
                    next_state <= STOP;
                else
                    next_state <= RUN;
                end if;

            when STOP =>
                if btn = '1' then
                    next_state <= IDLE;
                else
                    next_state <= STOP;
                end if;
        end case;
    end process;

    -- Saída baseada no estado atual (Moore)
    process(state)
    begin
        case state is
            when IDLE => led <= '0';
            when RUN  => led <= '1';
            when STOP => led <= '0';
        end case;
    end process;
end behavioral;
