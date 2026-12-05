library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bcd_adder is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end bcd_adder;

architecture Behavioral of bcd_adder is
begin
    process(A, B, CIN)
        variable bin_sum : unsigned(4 downto 0);
        variable cin_u   : unsigned(4 downto 0);
    begin
        cin_u := (others => '0');
        cin_u(0) := CIN;
        bin_sum := ('0' & unsigned(A)) + ('0' & unsigned(B)) + cin_u;
        if bin_sum > 9 then
            bin_sum := bin_sum + 6;
            COUT <= '1';
        else
            COUT <= '0';
        end if;
        SUM <= std_logic_vector(bin_sum(3 downto 0));
    end process;
end Behavioral;
