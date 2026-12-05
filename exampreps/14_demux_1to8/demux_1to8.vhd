library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity demux_1to8 is
    Port (
        DIN : in  STD_LOGIC;
        S   : in  STD_LOGIC_VECTOR(2 downto 0);
        Y   : out STD_LOGIC_VECTOR(7 downto 0)
    );
end demux_1to8;

architecture Behavioral of demux_1to8 is
begin
    process(DIN, S)
    begin
        Y <= (others => '0');
        case S is
            when "000"  => Y(0) <= DIN;
            when "001"  => Y(1) <= DIN;
            when "010"  => Y(2) <= DIN;
            when "011"  => Y(3) <= DIN;
            when "100"  => Y(4) <= DIN;
            when "101"  => Y(5) <= DIN;
            when "110"  => Y(6) <= DIN;
            when "111"  => Y(7) <= DIN;
            when others => Y <= (others => '0');
        end case;
    end process;
end Behavioral;
