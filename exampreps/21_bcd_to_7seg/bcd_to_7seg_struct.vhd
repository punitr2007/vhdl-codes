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

entity and4_gate is
    Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
end and4_gate;

architecture Dataflow of and4_gate is
begin
    Y <= A and B and C and D;
end Dataflow;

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

entity or8_gate is
    Port (I0, I1, I2, I3, I4, I5, I6, I7 : in STD_LOGIC; Y : out STD_LOGIC);
end or8_gate;

architecture Dataflow of or8_gate is
begin
    Y <= I0 or I1 or I2 or I3 or I4 or I5 or I6 or I7;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity or2_gate is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end or2_gate;

architecture Dataflow of or2_gate is
begin
    Y <= A or B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_to_7seg_struct is
    Port (
        BCD : in  STD_LOGIC_VECTOR(3 downto 0);
        SEG : out STD_LOGIC_VECTOR(6 downto 0) -- "abcdefg" (active high)
    );
end bcd_to_7seg_struct;

architecture Structural of bcd_to_7seg_struct is
    component inv_gate
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component and4_gate
        Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component or4_gate
        Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component or8_gate
        Port (I0, I1, I2, I3, I4, I5, I6, I7 : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component or2_gate
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal n3, n2, n1, n0 : STD_LOGIC;
    signal m0, m1, m2, m3, m4, m5, m6, m7, m8, m9 : STD_LOGIC;
    signal c_lo : STD_LOGIC;
begin
    INV3: inv_gate port map (A => BCD(3), Y => n3);
    INV2: inv_gate port map (A => BCD(2), Y => n2);
    INV1: inv_gate port map (A => BCD(1), Y => n1);
    INV0: inv_gate port map (A => BCD(0), Y => n0);

    -- Minterms 0..9 (10..15 stay 0 so invalid BCD blanks the display)
    M_0: and4_gate port map (A => n3,     B => n2,     C => n1,     D => n0,     Y => m0);
    M_1: and4_gate port map (A => n3,     B => n2,     C => n1,     D => BCD(0), Y => m1);
    M_2: and4_gate port map (A => n3,     B => n2,     C => BCD(1), D => n0,     Y => m2);
    M_3: and4_gate port map (A => n3,     B => n2,     C => BCD(1), D => BCD(0), Y => m3);
    M_4: and4_gate port map (A => n3,     B => BCD(2), C => n1,     D => n0,     Y => m4);
    M_5: and4_gate port map (A => n3,     B => BCD(2), C => n1,     D => BCD(0), Y => m5);
    M_6: and4_gate port map (A => n3,     B => BCD(2), C => BCD(1), D => n0,     Y => m6);
    M_7: and4_gate port map (A => n3,     B => BCD(2), C => BCD(1), D => BCD(0), Y => m7);
    M_8: and4_gate port map (A => BCD(3), B => n2,     C => n1,     D => n0,     Y => m8);
    M_9: and4_gate port map (A => BCD(3), B => n2,     C => n1,     D => BCD(0), Y => m9);

    -- a = SEG(6): 0,2,3,5,6,7,8,9
    OR_A: or8_gate port map (I0 => m0, I1 => m2, I2 => m3, I3 => m5, I4 => m6, I5 => m7, I6 => m8, I7 => m9, Y => SEG(6));
    -- b = SEG(5): 0,1,2,3,4,7,8,9
    OR_B: or8_gate port map (I0 => m0, I1 => m1, I2 => m2, I3 => m3, I4 => m4, I5 => m7, I6 => m8, I7 => m9, Y => SEG(5));
    -- c = SEG(4): 0,1,3,4,5,6,7,8,9
    OR_C1: or8_gate port map (I0 => m0, I1 => m1, I2 => m3, I3 => m4, I4 => m5, I5 => m6, I6 => m7, I7 => m8, Y => c_lo);
    OR_C2: or2_gate port map (A => c_lo, B => m9, Y => SEG(4));
    -- d = SEG(3): 0,2,3,5,6,8,9
    OR_D: or8_gate port map (I0 => m0, I1 => m2, I2 => m3, I3 => m5, I4 => m6, I5 => m8, I6 => m9, I7 => '0', Y => SEG(3));
    -- e = SEG(2): 0,2,6,8
    OR_E: or4_gate port map (A => m0, B => m2, C => m6, D => m8, Y => SEG(2));
    -- f = SEG(1): 0,4,5,6,8,9
    OR_F: or8_gate port map (I0 => m0, I1 => m4, I2 => m5, I3 => m6, I4 => m8, I5 => m9, I6 => '0', I7 => '0', Y => SEG(1));
    -- g = SEG(0): 2,3,4,5,6,8,9
    OR_G: or8_gate port map (I0 => m2, I1 => m3, I2 => m4, I3 => m5, I4 => m6, I5 => m8, I6 => m9, I7 => '0', Y => SEG(0));
end Structural;
