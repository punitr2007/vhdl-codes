-- PROM / ROM Lookup-Table implementing a 2-bit x 2-bit Multiplier (Structural Modeling)
-- 4-to-16 Decoder (AND plane) + Programmable OR plane
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity dec4to16_prom is
    Port (
        ADDR : in  STD_LOGIC_VECTOR(3 downto 0);
        M    : out STD_LOGIC_VECTOR(15 downto 0)
    );
end dec4to16_prom;

architecture Dataflow of dec4to16_prom is
begin
    gen_m: for i in 0 to 15 generate
        M(i) <= '1' when to_integer(unsigned(ADDR)) = i else '0';
    end generate;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity prom_or_plane is
    Port (
        M    : in  STD_LOGIC_VECTOR(15 downto 0);
        DOUT : out STD_LOGIC_VECTOR(3 downto 0)
    );
end prom_or_plane;

architecture Dataflow of prom_or_plane is
begin
    DOUT(0) <= M(5) or M(7) or M(13) or M(15);
    DOUT(1) <= M(6) or M(7) or M(9) or M(11) or M(13) or M(14);
    DOUT(2) <= M(10) or M(11) or M(14);
    DOUT(3) <= M(15);
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity prom_2x2_multiplier_struct is
    Port (
        ADDR : in  STD_LOGIC_VECTOR(3 downto 0);
        DOUT : out STD_LOGIC_VECTOR(3 downto 0)
    );
end prom_2x2_multiplier_struct;

architecture Structural of prom_2x2_multiplier_struct is
    component dec4to16_prom
        Port (ADDR : in STD_LOGIC_VECTOR(3 downto 0); M : out STD_LOGIC_VECTOR(15 downto 0));
    end component;
    component prom_or_plane
        Port (M : in STD_LOGIC_VECTOR(15 downto 0); DOUT : out STD_LOGIC_VECTOR(3 downto 0));
    end component;

    signal minterms : STD_LOGIC_VECTOR(15 downto 0);
begin
    DEC:      dec4to16_prom port map (ADDR => ADDR, M => minterms);
    OR_PLANE: prom_or_plane port map (M => minterms, DOUT => DOUT);
end Structural;
