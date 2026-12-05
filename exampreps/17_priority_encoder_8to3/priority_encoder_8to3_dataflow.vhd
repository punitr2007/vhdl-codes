library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity priority_encoder_8to3_dataflow is
    Port (
        D     : in  STD_LOGIC_VECTOR(7 downto 0);
        Y     : out STD_LOGIC_VECTOR(2 downto 0);
        VALID : out STD_LOGIC
    );
end priority_encoder_8to3_dataflow;

architecture Dataflow of priority_encoder_8to3_dataflow is
begin
    Y <= "111" when D(7) = '1' else
         "110" when D(6) = '1' else
         "101" when D(5) = '1' else
         "100" when D(4) = '1' else
         "011" when D(3) = '1' else
         "010" when D(2) = '1' else
         "001" when D(1) = '1' else
         "000";

    VALID <= D(7) or D(6) or D(5) or D(4) or D(3) or D(2) or D(1) or D(0);
end Dataflow;
