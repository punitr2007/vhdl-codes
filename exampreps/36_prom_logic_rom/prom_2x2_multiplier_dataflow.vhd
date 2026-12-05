-- PROM / ROM Lookup-Table implementing a 2-bit x 2-bit Multiplier - Dataflow Modeling
-- Address = A1 A0 B1 B0 (16 x 4-bit ROM)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity prom_2x2_multiplier_dataflow is
    Port (
        ADDR : in  STD_LOGIC_VECTOR(3 downto 0); -- ADDR(3:2)=A, ADDR(1:0)=B
        DOUT : out STD_LOGIC_VECTOR(3 downto 0)  -- Product A * B
    );
end prom_2x2_multiplier_dataflow;

architecture Dataflow of prom_2x2_multiplier_dataflow is
begin
    with ADDR select
        DOUT <= "0000" when "0000" | "0001" | "0010" | "0011" | "0100" | "1000" | "1100",
                "0001" when "0101",
                "0010" when "0110" | "1001",
                "0011" when "0111" | "1101",
                "0100" when "1010",
                "0110" when "1011" | "1110",
                "1001" when "1111",
                "0000" when others;
end Dataflow;
