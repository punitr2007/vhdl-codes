-- 2024 Paper Q4(b) - 3-to-8 Decoder (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dec_inv is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end dec_inv;

architecture Dataflow of dec_inv is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dec_and4 is
    Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
end dec_and4;

architecture Dataflow of dec_and4 is
begin
    Y <= A and B and C and D;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoder_3to8_struct is
    Port (
        EN : in  STD_LOGIC;
        A  : in  STD_LOGIC_VECTOR(2 downto 0);
        Y  : out STD_LOGIC_VECTOR(7 downto 0)
    );
end decoder_3to8_struct;

architecture Structural of decoder_3to8_struct is
    component dec_inv
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component dec_and4
        Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal nA : STD_LOGIC_VECTOR(2 downto 0);
begin
    INV0: dec_inv port map (A => A(0), Y => nA(0));
    INV1: dec_inv port map (A => A(1), Y => nA(1));
    INV2: dec_inv port map (A => A(2), Y => nA(2));

    G0: dec_and4 port map (A => EN, B => nA(2), C => nA(1), D => nA(0), Y => Y(0));
    G1: dec_and4 port map (A => EN, B => nA(2), C => nA(1), D =>  A(0), Y => Y(1));
    G2: dec_and4 port map (A => EN, B => nA(2), C =>  A(1), D => nA(0), Y => Y(2));
    G3: dec_and4 port map (A => EN, B => nA(2), C =>  A(1), D =>  A(0), Y => Y(3));
    G4: dec_and4 port map (A => EN, B =>  A(2), C => nA(1), D => nA(0), Y => Y(4));
    G5: dec_and4 port map (A => EN, B =>  A(2), C => nA(1), D =>  A(0), Y => Y(5));
    G6: dec_and4 port map (A => EN, B =>  A(2), C =>  A(1), D => nA(0), Y => Y(6));
    G7: dec_and4 port map (A => EN, B =>  A(2), C =>  A(1), D =>  A(0), Y => Y(7));
end Structural;
