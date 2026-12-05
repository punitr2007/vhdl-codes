library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity hs_xor2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end hs_xor2;

architecture Dataflow of hs_xor2 is
begin
    Y <= A xor B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity hs_inv is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end hs_inv;

architecture Dataflow of hs_inv is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity hs_and2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end hs_and2;

architecture Dataflow of hs_and2 is
begin
    Y <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_subtractor_struct is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        DIFF : out STD_LOGIC;
        BORR : out STD_LOGIC
    );
end half_subtractor_struct;

architecture Structural of half_subtractor_struct is
    component hs_xor2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component hs_inv
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component hs_and2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal nA : STD_LOGIC;
begin
    U_XOR: hs_xor2 port map (A => A, B => B, Y => DIFF);
    U_INV: hs_inv  port map (A => A, Y => nA);
    U_AND: hs_and2 port map (A => nA, B => B, Y => BORR);
end Structural;
