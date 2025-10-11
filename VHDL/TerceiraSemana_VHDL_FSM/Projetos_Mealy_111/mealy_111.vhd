library ieee;
use ieee.std_logic_1164.all;

entity mealy_111 is
    port (
        clk   : in std_logic;
        reset : in std_logic;
        din   : in std_logic;
        dout  : out std_logic
    );
end mealy_111;

architecture behavior of mealy_111 is
    type state_type is (S0, S1, S2);
    signal state, next_state : state_type;
begin
    process(clk, reset)
    begin
        if reset = '1' then
            state <= S0;
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    process(state, din)
    begin
        dout <= '0';  -- padrão saída
        case state is
            when S0 =>
                if din = '1' then
                    next_state <= S1;
                else
                    next_state <= S0;
                end if;

            when S1 =>
                if din = '1' then
                    next_state <= S2;
                else
                    next_state <= S0;
                end if;
                
            when S2 =>
                if din = '1' then
                    dout <= '1';  -- saída ativa na transição que confirma sequência "111"
                    next_state <= S2;  -- mantém estado se continuar '1'
                else
                    next_state <= S0;
                end if;
                
            when others =>
                next_state <= S0;
        end case;
    end process;
end behavior;
