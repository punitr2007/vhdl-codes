library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity inv_gate is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end inv_gate;

architecture Dataflow of inv_gate is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity and3_gate is
    Port (A, B, C : in STD_LOGIC; Y : out STD_LOGIC);
end and3_gate;

architecture Dataflow of and3_gate is
begin
    Y <= A and B and C;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoder_2to4_struct is
    Port (
        EN : in  STD_LOGIC;
        A  : in  STD_LOGIC_VECTOR(1 downto 0);
        Y  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end decoder_2to4_struct;

architecture Structural of decoder_2to4_struct is
    component inv_gate
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component and3_gate
        Port (A, B, C : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal na0, na1 : STD_LOGIC;
begin
    INV0: inv_gate port map (A => A(0), Y => na0);
    INV1: inv_gate port map (A => A(1), Y => na1);

    AND0: and3_gate port map (A => EN, B => na1,  C => na0,  Y => Y(0));
    AND1: and3_gate port map (A => EN, B => na1,  C => A(0), Y => Y(1));
    AND2: and3_gate port map (A => EN, B => A(1), C => na0,  Y => Y(2));
    AND3: and3_gate port map (A => EN, B => A(1), C => A(0), Y => Y(3));
end Structural;
