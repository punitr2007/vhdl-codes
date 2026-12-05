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

entity xnor2_gate is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end xnor2_gate;

architecture Dataflow of xnor2_gate is
begin
    Y <= A xnor B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity and2_gate is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end and2_gate;

architecture Dataflow of and2_gate is
begin
    Y <= A and B;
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

entity or2_gate is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end or2_gate;

architecture Dataflow of or2_gate is
begin
    Y <= A or B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparator_2bit_struct is
    Port (
        A  : in  STD_LOGIC_VECTOR(1 downto 0);
        B  : in  STD_LOGIC_VECTOR(1 downto 0);
        GT : out STD_LOGIC; -- A > B
        EQ : out STD_LOGIC; -- A = B
        LT : out STD_LOGIC  -- A < B
    );
end comparator_2bit_struct;

architecture Structural of comparator_2bit_struct is
    component inv_gate
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component xnor2_gate
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component and2_gate
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component and3_gate
        Port (A, B, C : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component or2_gate
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal na1, na0, nb1, nb0 : STD_LOGIC;
    signal eq1, eq0           : STD_LOGIC;
    signal gt_hi, gt_lo       : STD_LOGIC;
    signal lt_hi, lt_lo       : STD_LOGIC;
begin
    INV_A1: inv_gate port map (A => A(1), Y => na1);
    INV_A0: inv_gate port map (A => A(0), Y => na0);
    INV_B1: inv_gate port map (A => B(1), Y => nb1);
    INV_B0: inv_gate port map (A => B(0), Y => nb0);

    XNOR1: xnor2_gate port map (A => A(1), B => B(1), Y => eq1);
    XNOR0: xnor2_gate port map (A => A(0), B => B(0), Y => eq0);
    AND_EQ: and2_gate port map (A => eq1,  B => eq0,  Y => EQ);

    AND_GT_HI: and2_gate port map (A => A(1), B => nb1, Y => gt_hi);
    AND_GT_LO: and3_gate port map (A => eq1,  B => A(0), C => nb0, Y => gt_lo);
    OR_GT:     or2_gate  port map (A => gt_hi, B => gt_lo, Y => GT);

    AND_LT_HI: and2_gate port map (A => na1, B => B(1), Y => lt_hi);
    AND_LT_LO: and3_gate port map (A => eq1, B => na0,  C => B(0), Y => lt_lo);
    OR_LT:     or2_gate  port map (A => lt_hi, B => lt_lo, Y => LT);
end Structural;
