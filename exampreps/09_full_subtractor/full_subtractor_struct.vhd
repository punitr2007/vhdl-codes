library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fs_half_subtractor is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        DIFF : out STD_LOGIC;
        BORR : out STD_LOGIC
    );
end fs_half_subtractor;

architecture Dataflow of fs_half_subtractor is
begin
    DIFF <= A xor B;
    BORR <= (not A) and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fs_or2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end fs_or2;

architecture Dataflow of fs_or2 is
begin
    Y <= A or B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_subtractor_struct is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        BIN  : in  STD_LOGIC;
        DIFF : out STD_LOGIC;
        BOUT : out STD_LOGIC
    );
end full_subtractor_struct;

architecture Structural of full_subtractor_struct is
    component fs_half_subtractor
        Port (A, B : in STD_LOGIC; DIFF, BORR : out STD_LOGIC);
    end component;

    component fs_or2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal d1, b1, b2 : STD_LOGIC;
begin
    HS1: fs_half_subtractor port map (A => A,  B => B,   DIFF => d1,   BORR => b1);
    HS2: fs_half_subtractor port map (A => d1, B => BIN, DIFF => DIFF, BORR => b2);
    OR1: fs_or2             port map (A => b1, B => b2,  Y => BOUT);
end Structural;
