library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity flipflop_d is
    Port (
        D   : in  STD_LOGIC;
        CLK : in  STD_LOGIC;
        Q   : out STD_LOGIC;
        Qn  : out STD_LOGIC
    );
end entity;

architecture behav of flipflop_d is
  signal q_int : std_logic := '0';
begin
  process(clk)
  begin
    if rising_edge(clk) then
      q_int <= D;
    end if;
  end process;

  Q <= q_int;
  Qn <= not q_int;
end architecture;

