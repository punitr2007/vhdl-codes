-- 4-bit Asynchronous (Ripple) Up Counter (Structural Modeling using 4 Falling-Edge T Flip-Flops)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rc_tff_falling is
    Port (
        T     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end rc_tff_falling;

architecture Behavioral of rc_tff_falling is
    signal q_reg : STD_LOGIC := '0';
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            q_reg <= '0';
        elsif falling_edge(CLK) then
            if (T = '1') then
                q_reg <= not q_reg;
            end if;
        end if;
    end process;
    Q <= q_reg;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_counter_4bit_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end ripple_counter_4bit_struct;

architecture Structural of ripple_counter_4bit_struct is
    component rc_tff_falling
        Port (T, CLK, RESET : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    signal q_int : STD_LOGIC_VECTOR(3 downto 0);
begin
    FF0: rc_tff_falling port map (T => '1', CLK => CLK,      RESET => RESET, Q => q_int(0));
    FF1: rc_tff_falling port map (T => '1', CLK => q_int(0), RESET => RESET, Q => q_int(1));
    FF2: rc_tff_falling port map (T => '1', CLK => q_int(1), RESET => RESET, Q => q_int(2));
    FF3: rc_tff_falling port map (T => '1', CLK => q_int(2), RESET => RESET, Q => q_int(3));

    Q <= q_int;
end Structural;
