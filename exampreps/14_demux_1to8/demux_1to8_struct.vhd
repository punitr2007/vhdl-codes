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

entity demux_1to8_struct is
    Port (
        DIN : in  STD_LOGIC;
        S   : in  STD_LOGIC_VECTOR(2 downto 0);
        Y   : out STD_LOGIC_VECTOR(7 downto 0)
    );
end demux_1to8_struct;

architecture Structural of demux_1to8_struct is
    component inv_gate
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;
    component and4_gate
        Port (A, B, C, D : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal ns0, ns1, ns2 : STD_LOGIC;
begin
    INV0: inv_gate port map (A => S(0), Y => ns0);
    INV1: inv_gate port map (A => S(1), Y => ns1);
    INV2: inv_gate port map (A => S(2), Y => ns2);

    AND0: and4_gate port map (A => DIN, B => ns2,  C => ns1,  D => ns0,  Y => Y(0));
    AND1: and4_gate port map (A => DIN, B => ns2,  C => ns1,  D => S(0), Y => Y(1));
    AND2: and4_gate port map (A => DIN, B => ns2,  C => S(1), D => ns0,  Y => Y(2));
    AND3: and4_gate port map (A => DIN, B => ns2,  C => S(1), D => S(0), Y => Y(3));
    AND4: and4_gate port map (A => DIN, B => S(2), C => ns1,  D => ns0,  Y => Y(4));
    AND5: and4_gate port map (A => DIN, B => S(2), C => ns1,  D => S(0), Y => Y(5));
    AND6: and4_gate port map (A => DIN, B => S(2), C => S(1), D => ns0,  Y => Y(6));
    AND7: and4_gate port map (A => DIN, B => S(2), C => S(1), D => S(0), Y => Y(7));
end Structural;
