-- Excess-3 to BCD Converter (2024 Q2a: outputs all '1' for invalid inputs) - Dataflow
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity excess3_to_bcd_dataflow is
    Port (
        EX3 : in  STD_LOGIC_VECTOR(3 downto 0);
        BCD : out STD_LOGIC_VECTOR(3 downto 0)
    );
end excess3_to_bcd_dataflow;

architecture Dataflow of excess3_to_bcd_dataflow is
begin
    BCD <= std_logic_vector(unsigned(EX3) - 3) when (unsigned(EX3) >= 3 and unsigned(EX3) <= 12) else
           "1111";
end Dataflow;
