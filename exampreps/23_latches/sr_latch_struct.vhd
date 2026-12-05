-- Gated SR Latch (Structural Modeling using 2-input NAND Gates)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity srl_nand2 is
    Port (
        A : in  STD_LOGIC;
        B : in  STD_LOGIC;
        Y : out STD_LOGIC
    );
end srl_nand2;

architecture Dataflow of srl_nand2 is
begin
    Y <= A nand B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sr_latch_struct is
    Port (
        S     : in  STD_LOGIC;
        R     : in  STD_LOGIC;
        EN    : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end sr_latch_struct;

architecture Structural of sr_latch_struct is
    component srl_nand2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal s_n, r_n : STD_LOGIC;
    signal q_int    : STD_LOGIC := '0';
    signal qb_int   : STD_LOGIC := '1';
begin
    N1: srl_nand2 port map (A => S,   B => EN,     Y => s_n);
    N2: srl_nand2 port map (A => R,   B => EN,     Y => r_n);
    N3: srl_nand2 port map (A => s_n, B => qb_int, Y => q_int);
    N4: srl_nand2 port map (A => r_n, B => q_int,  Y => qb_int);

    Q     <= q_int;
    Q_BAR <= qb_int;
end Structural;
