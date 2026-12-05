-- PROM / ROM Lookup-Table implementing a 2-bit x 2-bit Multiplier (Unit 2 PROM topic)
-- Address = A1 A0 B1 B0 (16 x 4-bit ROM)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity prom_2x2_multiplier is
    Port (
        ADDR : in  STD_LOGIC_VECTOR(3 downto 0); -- ADDR(3:2)=A, ADDR(1:0)=B
        DOUT : out STD_LOGIC_VECTOR(3 downto 0)  -- Product A * B
    );
end prom_2x2_multiplier;

architecture Behavioral of prom_2x2_multiplier is
    type rom_type is array (0 to 15) of STD_LOGIC_VECTOR(3 downto 0);
    constant ROM : rom_type := (
        0  => "0000", -- 0*0 = 0
        1  => "0000", -- 0*1 = 0
        2  => "0000", -- 0*2 = 0
        3  => "0000", -- 0*3 = 0
        4  => "0000", -- 1*0 = 0
        5  => "0001", -- 1*1 = 1
        6  => "0010", -- 1*2 = 2
        7  => "0011", -- 1*3 = 3
        8  => "0000", -- 2*0 = 0
        9  => "0010", -- 2*1 = 2
        10 => "0100", -- 2*2 = 4
        11 => "0110", -- 2*3 = 6
        12 => "0000", -- 3*0 = 0
        13 => "0011", -- 3*1 = 3
        14 => "0110", -- 3*2 = 6
        15 => "1001"  -- 3*3 = 9
    );
begin
    DOUT <= ROM(to_integer(unsigned(ADDR)));
end Behavioral;
