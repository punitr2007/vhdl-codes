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

entity incrementor_4bit_struct is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        INC  : in  STD_LOGIC; -- '1' to increment by 1
        S    : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end incrementor_4bit_struct;

architecture Structural of incrementor_4bit_struct is
    component ha_comp
        Port (
            A : in  STD_LOGIC;
            B : in  STD_LOGIC;
            S : out STD_LOGIC;
            C : out STD_LOGIC
        );
    end component;

    signal c1, c2, c3 : STD_LOGIC;
begin
    HA0: ha_comp port map (A => A(0), B => INC, S => S(0), C => c1);
    HA1: ha_comp port map (A => A(1), B => c1,  S => S(1), C => c2);
    HA2: ha_comp port map (A => A(2), B => c2,  S => S(2), C => c3);
    HA3: ha_comp port map (A => A(3), B => c3,  S => S(3), C => COUT);
end Structural;
