-- 4-bit Universal Shift Register
-- SEL="00": Hold, "01": Shift Right (SIN_R), "10": Shift Left (SIN_L), "11": Parallel Load (PIN)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity universal_shift_reg_4bit is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        SEL   : in  STD_LOGIC_VECTOR(1 downto 0);
        SIN_R : in  STD_LOGIC;
        SIN_L : in  STD_LOGIC;
        PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end universal_shift_reg_4bit;

architecture Behavioral of universal_shift_reg_4bit is
    signal reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            reg <= "0000";
        elsif rising_edge(CLK) then
            case SEL is
                when "00"   => reg <= reg;                    -- Hold
                when "01"   => reg <= SIN_R & reg(3 downto 1); -- Shift Right
                when "10"   => reg <= reg(2 downto 0) & SIN_L; -- Shift Left
                when "11"   => reg <= PIN;                    -- Parallel Load
                when others => reg <= reg;
            end case;
        end if;
    end process;
    Q <= reg;
end Behavioral;
