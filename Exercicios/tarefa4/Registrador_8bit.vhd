library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Registrador_8bit is
    Port (
        D   : in  STD_LOGIC_VECTOR(7 downto 0);
        CLK : in  STD_LOGIC;
        Q   : out STD_LOGIC_VECTOR(7 downto 0);
        Qn  : out STD_LOGIC_VECTOR(7 downto 0)
    );
end entity;

architecture Structural of Registrador_8bit is

    component flipflop_d
        Port (
            D   : in  STD_LOGIC;
            CLK : in  STD_LOGIC;
            Q   : out STD_LOGIC;
            Qn  : out STD_LOGIC
        );
    end component;

begin
    -- Gerar 8 flip-flops (um para cada bit)
    gen_ff: for i in 0 to 7 generate
        ff_i: flipflop_d
            port map (
                D   => D(i),
                CLK => CLK,
                Q   => Q(i),
                Qn  => Qn(i)
            );
    end generate;
end architecture;
