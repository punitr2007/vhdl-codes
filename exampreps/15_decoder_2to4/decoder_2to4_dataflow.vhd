library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoder_2to4_dataflow is
    Port (
        EN : in  STD_LOGIC;
        A  : in  STD_LOGIC_VECTOR(1 downto 0);
        Y  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end decoder_2to4_dataflow;

architecture Dataflow of decoder_2to4_dataflow is
    signal sel : STD_LOGIC_VECTOR(2 downto 0);
begin
    sel <= EN & A;
    with sel select
        Y <= "0001" when "100",
             "0010" when "101",
             "0100" when "110",
             "1000" when "111",
             "0000" when others;
end Dataflow;
