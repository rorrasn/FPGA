library ieee;
use ieee.std_logic_1164.all;

entity detector_1011 is
    port (
        clk   : in  std_logic;
        reset : in  std_logic;
        X     : in  std_logic;
        Z     : out std_logic
    );
end detector_1011;

architecture mealy_fsm of detector_1011 is
    type state_type is (S0, S1, S2, S3);
    signal current_state, next_state : state_type;
begin

    -- Processo 1: Transição de estado
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                current_state <= S0;
            else
                current_state <= next_state;
            end if;
        end if;
    end process;

    -- Processo 2: Lógica de transição e saída (Mealy)
    process(current_state, X)
    begin
        case current_state is
            when S0 =>
                if X = '1' then
                    next_state <= S1;
                    Z <= '0';
                else
                    next_state <= S0;
                    Z <= '0';
                end if;

            when S1 =>
                if X = '0' then
                    next_state <= S2;
                    Z <= '0';
                else
                    next_state <= S1;
                    Z <= '0';
                end if;

            when S2 =>
                if X = '1' then
                    next_state <= S3;
                    Z <= '0';
                else
                    next_state <= S0;
                    Z <= '0';
                end if;

            when S3 =>
                if X = '1' then
                    next_state <= S1;
                    Z <= '1'; -- Detectou 1011
                else
                    next_state <= S2;
                    Z <= '0';
                end if;

            when others =>
                next_state <= S0;
                Z <= '0';
        end case;
    end process;

end architecture;
