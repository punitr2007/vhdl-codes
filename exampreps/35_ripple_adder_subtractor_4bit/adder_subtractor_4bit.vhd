-- 4-bit Parallel Adder/Subtractor (M=0 -> A+B, M=1 -> A-B via 2's complement)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fa_unit is
    Port (
        A, B, CIN : in  STD_LOGIC;
        SUM, COUT : out STD_LOGIC
    );
end fa_unit;

architecture Dataflow of fa_unit is
begin
    SUM  <= A xor B xor CIN;
    COUT <= (A and B) or (B and CIN) or (A and CIN);
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_subtractor_4bit is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        M    : in  STD_LOGIC; -- '0' = Add, '1' = Subtract
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end adder_subtractor_4bit;

architecture Structural of adder_subtractor_4bit is
    component fa_unit
        Port (A, B, CIN : in STD_LOGIC; SUM, COUT : out STD_LOGIC);
    end component;

    signal b_mod : STD_LOGIC_VECTOR(3 downto 0);
    signal c     : STD_LOGIC_VECTOR(4 downto 0);
begin
    c(0) <= M;
    gen_fa: for i in 0 to 3 generate
        b_mod(i) <= B(i) xor M;
        FA_I: fa_unit port map (
            A    => A(i),
            B    => b_mod(i),
            CIN  => c(i),
            SUM  => SUM(i),
            COUT => c(i + 1)
        );
    end generate;
    COUT <= c(4);
end Structural;
