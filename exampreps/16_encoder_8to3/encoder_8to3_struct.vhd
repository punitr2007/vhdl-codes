library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity or4_gate is
    Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
end or4_gate;

architecture Dataflow of or4_gate is
begin
    Y <= A or B or C or D;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_8to3_struct is
    Port (
        D : in  STD_LOGIC_VECTOR(7 downto 0);
        Y : out STD_LOGIC_VECTOR(2 downto 0)
    );
end encoder_8to3_struct;

architecture Structural of encoder_8to3_struct is
    component or4_gate
        Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
begin
    OR_Y0: or4_gate port map (A => D(1), B => D(3), C => D(5), D => D(7), Y => Y(0));
    OR_Y1: or4_gate port map (A => D(2), B => D(3), C => D(6), D => D(7), Y => Y(1));
    OR_Y2: or4_gate port map (A => D(4), B => D(5), C => D(6), D => D(7), Y => Y(2));
end Structural;
