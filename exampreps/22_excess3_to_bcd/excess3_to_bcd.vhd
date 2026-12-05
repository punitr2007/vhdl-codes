-- Excess-3 to BCD Converter (2024 Q2a: outputs all '1' for invalid inputs)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity excess3_to_bcd is
    Port (
        EX3 : in  STD_LOGIC_VECTOR(3 downto 0);
        BCD : out STD_LOGIC_VECTOR(3 downto 0)
    );
end excess3_to_bcd;

architecture Behavioral of excess3_to_bcd is
begin
    process(EX3)
        variable val : integer range 0 to 15;
    begin
        val := to_integer(unsigned(EX3));
        if val >= 3 and val <= 12 then
            BCD <= std_logic_vector(to_unsigned(val - 3, 4));
        else
            BCD <= "1111";
        end if;
    end process;
end Behavioral;
