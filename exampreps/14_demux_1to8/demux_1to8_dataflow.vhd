library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity demux_1to8_dataflow is
    Port (
        DIN : in  STD_LOGIC;
        S   : in  STD_LOGIC_VECTOR(2 downto 0);
        Y   : out STD_LOGIC_VECTOR(7 downto 0)
    );
end demux_1to8_dataflow;

architecture Dataflow of demux_1to8_dataflow is
begin
    Y(0) <= DIN when S = "000" else '0';
    Y(1) <= DIN when S = "001" else '0';
    Y(2) <= DIN when S = "010" else '0';
    Y(3) <= DIN when S = "011" else '0';
    Y(4) <= DIN when S = "100" else '0';
    Y(5) <= DIN when S = "101" else '0';
    Y(6) <= DIN when S = "110" else '0';
    Y(7) <= DIN when S = "111" else '0';
end Dataflow;
