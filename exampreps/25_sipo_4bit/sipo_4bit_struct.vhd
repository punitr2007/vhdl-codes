-- 4-bit SIPO Shift Register (Structural Modeling using 4 D Flip-Flops)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sipo_dff is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end sipo_dff;

architecture Behavioral of sipo_dff is
    signal q_reg : STD_LOGIC := '0';
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif rising_edge(CLK) then
            q_reg <= D;
        end if;
    end process;
    Q <= q_reg;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sipo_4bit_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        SIN   : in  STD_LOGIC;
        POUT  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end sipo_4bit_struct;

architecture Structural of sipo_4bit_struct is
    component sipo_dff
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal q_int : STD_LOGIC_VECTOR(3 downto 0);
begin
    FF3: sipo_dff port map (CLK => CLK, RESET => RESET, D => SIN,      Q => q_int(3));
    FF2: sipo_dff port map (CLK => CLK, RESET => RESET, D => q_int(3), Q => q_int(2));
    FF1: sipo_dff port map (CLK => CLK, RESET => RESET, D => q_int(2), Q => q_int(1));
    FF0: sipo_dff port map (CLK => CLK, RESET => RESET, D => q_int(1), Q => q_int(0));

    POUT <= q_int;
end Structural;
