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

entity and4_gate is
    Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
end and4_gate;

architecture Dataflow of and4_gate is
begin
    Y <= A and B and C and D;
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

entity or4_gate is
    Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
end or4_gate;

architecture Dataflow of or4_gate is
begin
    Y <= A or B or C or D;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity priority_encoder_8to3_struct is
    Port (
        D     : in  STD_LOGIC_VECTOR(7 downto 0);
        Y     : out STD_LOGIC_VECTOR(2 downto 0);
        VALID : out STD_LOGIC
    );
end priority_encoder_8to3_struct;

architecture Structural of priority_encoder_8to3_struct is
    component inv_gate
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component and2_gate
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component and3_gate
        Port (A, B, C : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component and4_gate
        Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component or2_gate
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component or4_gate
        Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal nd2, nd4, nd5, nd6          : STD_LOGIC;
    signal or32, y1_t                  : STD_LOGIC;
    signal y0_t1, y0_t2, y0_t3         : STD_LOGIC;
    signal v_hi, v_lo                  : STD_LOGIC;
begin
    INV2: inv_gate port map (A => D(2), Y => nd2);
    INV4: inv_gate port map (A => D(4), Y => nd4);
    INV5: inv_gate port map (A => D(5), Y => nd5);
    INV6: inv_gate port map (A => D(6), Y => nd6);

    -- VALID = D7 + D6 + D5 + D4 + D3 + D2 + D1 + D0
    OR_VHI: or4_gate port map (A => D(7), B => D(6), C => D(5), D => D(4), Y => v_hi);
    OR_VLO: or4_gate port map (A => D(3), B => D(2), C => D(1), D => D(0), Y => v_lo);
    OR_V:   or2_gate port map (A => v_hi, B => v_lo, Y => VALID);

    -- Y(2) = D7 + D6 + D5 + D4
    OR_Y2:  or4_gate port map (A => D(7), B => D(6), C => D(5), D => D(4), Y => Y(2));

    -- Y(1) = D7 + D6 + (nd5 * nd4 * (D3 + D2))
    OR_32:  or2_gate  port map (A => D(3), B => D(2), Y => or32);
    AND_Y1: and3_gate port map (A => nd5,  B => nd4,  C => or32, Y => y1_t);
    OR_Y1:  or4_gate  port map (A => D(7), B => D(6), C => y1_t, D => '0', Y => Y(1));

    -- Y(0) = D7 + (nd6 * D5) + (nd6 * nd4 * D3) + (nd6 * nd4 * nd2 * D1)
    AND_Y0_1: and2_gate port map (A => nd6, B => D(5), Y => y0_t1);
    AND_Y0_2: and3_gate port map (A => nd6, B => nd4, C => D(3), Y => y0_t2);
    AND_Y0_3: and4_gate port map (A => nd6, B => nd4, C => nd2, D => D(1), Y => y0_t3);
    OR_Y0:    or4_gate  port map (A => D(7), B => y0_t1, C => y0_t2, D => y0_t3, Y => Y(0));
end Structural;
