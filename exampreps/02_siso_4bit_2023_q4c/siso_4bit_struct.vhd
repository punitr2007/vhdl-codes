-- 2023 Paper Q4(c) - 4-Bit SISO Shift Register (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity siso_dff is
    Port (
        D     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end siso_dff;

architecture Behavioral of siso_dff is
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

entity siso_4bit_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        SIN   : in  STD_LOGIC;
        SOUT  : out STD_LOGIC
    );
end siso_4bit_struct;

architecture Structural of siso_4bit_struct is
    component siso_dff
        Port (
            D     : in  STD_LOGIC;
            CLK   : in  STD_LOGIC;
            RESET : in  STD_LOGIC;
            Q     : out STD_LOGIC
        );
    end component;

    signal q_int : STD_LOGIC_VECTOR(3 downto 0);
begin
    FF3: siso_dff port map (D => SIN,      CLK => CLK, RESET => RESET, Q => q_int(3));
    FF2: siso_dff port map (D => q_int(3), CLK => CLK, RESET => RESET, Q => q_int(2));
    FF1: siso_dff port map (D => q_int(2), CLK => CLK, RESET => RESET, Q => q_int(1));
    FF0: siso_dff port map (D => q_int(1), CLK => CLK, RESET => RESET, Q => q_int(0));

    SOUT <= q_int(0);
end Structural;
