-- 4-bit Universal Shift Register - Dataflow Modeling
-- SEL="00": Hold, "01": Shift Right (SIN_R), "10": Shift Left (SIN_L), "11": Parallel Load (PIN)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity universal_shift_reg_4bit_dataflow is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        SEL   : in  STD_LOGIC_VECTOR(1 downto 0);
        SIN_R : in  STD_LOGIC;
        SIN_L : in  STD_LOGIC;
        PIN   : in  STD_LOGIC_VECTOR(3 downto 0);
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end universal_shift_reg_4bit_dataflow;

architecture Dataflow of universal_shift_reg_4bit_dataflow is
    signal reg      : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal next_reg : STD_LOGIC_VECTOR(3 downto 0);
begin
    with SEL select
        next_reg <= reg                     when "00",
                    SIN_R & reg(3 downto 1) when "01",
                    reg(2 downto 0) & SIN_L when "10",
                    PIN                     when "11",
                    reg                     when others;

    reg <= "0000"   when RESET = '1' else
           next_reg when rising_edge(CLK);

    Q <= reg;
end Dataflow;
