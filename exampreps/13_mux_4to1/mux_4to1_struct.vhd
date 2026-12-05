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

entity or4_gate is
    Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
end or4_gate;

architecture Dataflow of or4_gate is
begin
    Y <= A or B or C or D;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_4to1_struct is
    Port (
        I : in  STD_LOGIC_VECTOR(3 downto 0);
        S : in  STD_LOGIC_VECTOR(1 downto 0);
        Y : out STD_LOGIC
    );
end mux_4to1_struct;

architecture Structural of mux_4to1_struct is
    component inv_gate
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component and3_gate
        Port (A, B, C : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component or4_gate
        Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal ns0, ns1       : STD_LOGIC;
    signal m0, m1, m2, m3 : STD_LOGIC;
begin
    INV0: inv_gate port map (A => S(0), Y => ns0);
    INV1: inv_gate port map (A => S(1), Y => ns1);

    AND0: and3_gate port map (A => I(0), B => ns1,  C => ns0,  Y => m0);
    AND1: and3_gate port map (A => I(1), B => ns1,  C => S(0), Y => m1);
    AND2: and3_gate port map (A => I(2), B => S(1), C => ns0,  Y => m2);
    AND3: and3_gate port map (A => I(3), B => S(1), C => S(0), Y => m3);

    OR0: or4_gate port map (A => m0, B => m1, C => m2, D => m3, Y => Y);
end Structural;
