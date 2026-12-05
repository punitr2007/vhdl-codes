library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fa_half_adder is
    Port (
        A     : in  STD_LOGIC;
        B     : in  STD_LOGIC;
        SUM   : out STD_LOGIC;
        CARRY : out STD_LOGIC
    );
end fa_half_adder;

architecture Dataflow of fa_half_adder is
begin
    SUM   <= A xor B;
    CARRY <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fa_or2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end fa_or2;

architecture Dataflow of fa_or2 is
begin
    Y <= A or B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder_struct is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC;
        COUT : out STD_LOGIC
    );
end full_adder_struct;

architecture Structural of full_adder_struct is
    component fa_half_adder
        Port (A, B : in STD_LOGIC; SUM, CARRY : out STD_LOGIC);
    end component;

    component fa_or2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal s1, c1, c2 : STD_LOGIC;
begin
    HA1: fa_half_adder port map (A => A,  B => B,   SUM => s1,  CARRY => c1);
    HA2: fa_half_adder port map (A => s1, B => CIN, SUM => SUM, CARRY => c2);
    OR1: fa_or2        port map (A => c1, B => c2,  Y => COUT);
end Structural;
