-- Excess-3 to BCD Converter (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ex3_fa is
    Port (
        A    : in  STD_LOGIC;
        B    : in  STD_LOGIC;
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC;
        COUT : out STD_LOGIC
    );
end ex3_fa;

architecture Dataflow of ex3_fa is
begin
    SUM  <= A xor B xor CIN;
    COUT <= (A and B) or (B and CIN) or (A and CIN);
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ex3_inv_detect is
    Port (
        EX3     : in  STD_LOGIC_VECTOR(3 downto 0);
        INVALID : out STD_LOGIC
    );
end ex3_inv_detect;

architecture Dataflow of ex3_inv_detect is
begin
    -- Invalid for 0,1,2 (<3) and 13,14,15 (>12)
    INVALID <= ((not EX3(3)) and (not EX3(2)) and ((not EX3(1)) or (not EX3(0)))) or
               (EX3(3) and EX3(2) and (EX3(1) or EX3(0)));
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ex3_mux2 is
    Port (
        I0  : in  STD_LOGIC;
        I1  : in  STD_LOGIC;
        SEL : in  STD_LOGIC;
        Y   : out STD_LOGIC
    );
end ex3_mux2;

architecture Dataflow of ex3_mux2 is
begin
    Y <= I1 when SEL = '1' else I0;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity excess3_to_bcd_struct is
    Port (
        EX3 : in  STD_LOGIC_VECTOR(3 downto 0);
        BCD : out STD_LOGIC_VECTOR(3 downto 0)
    );
end excess3_to_bcd_struct;

architecture Structural of excess3_to_bcd_struct is
    component ex3_fa
        Port (A, B, CIN : in STD_LOGIC; SUM, COUT : out STD_LOGIC);
    end component;

    component ex3_inv_detect
        Port (EX3 : in STD_LOGIC_VECTOR(3 downto 0); INVALID : out STD_LOGIC);
    end component;

    component ex3_mux2
        Port (I0, I1, SEL : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal diff    : STD_LOGIC_VECTOR(3 downto 0);
    signal c       : STD_LOGIC_VECTOR(4 downto 0);
    signal invalid : STD_LOGIC;
    constant MINUS3 : STD_LOGIC_VECTOR(3 downto 0) := "1101"; -- 2's complement of -3
begin
    c(0) <= '0';

    gen_sub: for i in 0 to 3 generate
        FA_i: ex3_fa port map (
            A    => EX3(i),
            B    => MINUS3(i),
            CIN  => c(i),
            SUM  => diff(i),
            COUT => c(i + 1)
        );
    end generate;

    INV_DET: ex3_inv_detect port map (EX3 => EX3, INVALID => invalid);

    gen_mux: for i in 0 to 3 generate
        MUX_i: ex3_mux2 port map (
            I0  => diff(i),
            I1  => '1',
            SEL => invalid,
            Y   => BCD(i)
        );
    end generate;
end Structural;
