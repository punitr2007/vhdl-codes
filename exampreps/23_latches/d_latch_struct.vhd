-- Gated D Latch (Structural Modeling using NOT + NAND Gates)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dl_not1 is
    Port (
        A : in  STD_LOGIC;
        Y : out STD_LOGIC
    );
end dl_not1;

architecture Dataflow of dl_not1 is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dl_nand2 is
    Port (
        A : in  STD_LOGIC;
        B : in  STD_LOGIC;
        Y : out STD_LOGIC
    );
end dl_nand2;

architecture Dataflow of dl_nand2 is
begin
    Y <= A nand B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity d_latch_struct is
    Port (
        D     : in  STD_LOGIC;
        EN    : in  STD_LOGIC;
        Q     : out STD_LOGIC;
        Q_BAR : out STD_LOGIC
    );
end d_latch_struct;

architecture Structural of d_latch_struct is
    component dl_not1
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component dl_nand2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal d_bar    : STD_LOGIC;
    signal s_n, r_n : STD_LOGIC;
    signal q_int    : STD_LOGIC := '0';
    signal qb_int   : STD_LOGIC := '1';
begin
    INV1: dl_not1  port map (A => D,     Y => d_bar);
    N1:   dl_nand2 port map (A => D,     B => EN,     Y => s_n);
    N2:   dl_nand2 port map (A => d_bar, B => EN,     Y => r_n);
    N3:   dl_nand2 port map (A => s_n,   B => qb_int, Y => q_int);
    N4:   dl_nand2 port map (A => r_n,   B => q_int,  Y => qb_int);

    Q     <= q_int;
    Q_BAR <= qb_int;
end Structural;
