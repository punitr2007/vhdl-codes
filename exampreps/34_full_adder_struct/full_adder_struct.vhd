-- Full Adder using Structural Modeling (2 Half Adders + 1 OR Gate)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ha_comp is
    Port (
        A : in  STD_LOGIC;
        B : in  STD_LOGIC;
        S : out STD_LOGIC;
        C : out STD_LOGIC
    );
end ha_comp;

architecture Dataflow of ha_comp is
begin
    S <= A xor B;
    C <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity or2_comp is
    Port (
        X : in  STD_LOGIC;
        Y : in  STD_LOGIC;
        Z : out STD_LOGIC
    );
end or2_comp;

architecture Dataflow of or2_comp is
begin
    Z <= X or Y;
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
    component ha_comp
        Port (A, B : in STD_LOGIC; S, C : out STD_LOGIC);
    end component;
    component or2_comp
        Port (X, Y : in STD_LOGIC; Z : out STD_LOGIC);
    end component;

    signal s1, c1, c2 : STD_LOGIC;
begin
    HA1: ha_comp  port map (A => A,  B => B,   S => s1,  C => c1);
    HA2: ha_comp  port map (A => s1, B => CIN, S => SUM, C => c2);
    OR1: or2_comp port map (X => c1, Y => c2,  Z => COUT);
end Structural;
