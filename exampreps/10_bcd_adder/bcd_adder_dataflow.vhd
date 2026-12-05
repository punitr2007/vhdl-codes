-- BCD Adder (Dataflow Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bcd_adder_dataflow is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end bcd_adder_dataflow;

architecture Dataflow of bcd_adder_dataflow is
    signal cin_u     : unsigned(4 downto 0);
    signal bin_sum   : unsigned(4 downto 0);
    signal corr_sum  : unsigned(4 downto 0);
    signal carry_out : STD_LOGIC;
begin
    cin_u     <= "0000" & CIN;
    bin_sum   <= ('0' & unsigned(A)) + ('0' & unsigned(B)) + cin_u;
    carry_out <= '1' when bin_sum > 9 else '0';
    corr_sum  <= (bin_sum + 6) when carry_out = '1' else bin_sum;

    SUM  <= std_logic_vector(corr_sum(3 downto 0));
    COUT <= carry_out;
end Dataflow;
