library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_fa is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC;
        COUT : out STD_LOGIC
    );
end bcd_fa;

architecture Dataflow of bcd_fa is
begin
    SUM  <= A xor B xor CIN;
    COUT <= (A and B) or (B and CIN) or (A and CIN);
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_rca4 is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end bcd_rca4;

architecture Structural of bcd_rca4 is
    component bcd_fa
        Port (A, B, CIN : in STD_LOGIC; SUM, COUT : out STD_LOGIC);
    end component;

    signal c : STD_LOGIC_VECTOR(2 downto 0);
begin
    FA0: bcd_fa port map (A => A(0), B => B(0), CIN => CIN,  SUM => SUM(0), COUT => c(0));
    FA1: bcd_fa port map (A => A(1), B => B(1), CIN => c(0), SUM => SUM(1), COUT => c(1));
    FA2: bcd_fa port map (A => A(2), B => B(2), CIN => c(1), SUM => SUM(2), COUT => c(2));
    FA3: bcd_fa port map (A => A(3), B => B(3), CIN => c(2), SUM => SUM(3), COUT => COUT);
end Structural;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_and2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end bcd_and2;

architecture Dataflow of bcd_and2 is
begin
    Y <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_or3 is
    Port (A, B, C : in STD_LOGIC; Y : out STD_LOGIC);
end bcd_or3;

architecture Dataflow of bcd_or3 is
begin
    Y <= A or B or C;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_adder_struct is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end bcd_adder_struct;

architecture Structural of bcd_adder_struct is
    component bcd_rca4
        Port (
            A, B : in  STD_LOGIC_VECTOR(3 downto 0);
            CIN  : in  STD_LOGIC;
            SUM  : out STD_LOGIC_VECTOR(3 downto 0);
            COUT : out STD_LOGIC
        );
    end component;

    component bcd_and2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component bcd_or3
        Port (A, B, C : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal z          : STD_LOGIC_VECTOR(3 downto 0);
    signal k_carry    : STD_LOGIC;
    signal z32, z31   : STD_LOGIC;
    signal corr_flag  : STD_LOGIC;
    signal corr_vec   : STD_LOGIC_VECTOR(3 downto 0);
    signal unused_c   : STD_LOGIC;
begin
    -- First 4-bit binary addition
    RCA1: bcd_rca4 port map (A => A, B => B, CIN => CIN, SUM => z, COUT => k_carry);

    -- Correction detect: COUT = K or (Z(3) and Z(2)) or (Z(3) and Z(1))
    AND_32: bcd_and2 port map (A => z(3), B => z(2), Y => z32);
    AND_31: bcd_and2 port map (A => z(3), B => z(1), Y => z31);
    OR_C:   bcd_or3  port map (A => k_carry, B => z32, C => z31, Y => corr_flag);

    COUT     <= corr_flag;
    corr_vec <= '0' & corr_flag & corr_flag & '0';

    -- Second 4-bit binary addition (add 0110 when corr_flag = '1')
    RCA2: bcd_rca4 port map (A => z, B => corr_vec, CIN => '0', SUM => SUM, COUT => unused_c);
end Structural;
