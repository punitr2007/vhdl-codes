-- Mod-3 Up/Down Synchronous Counter (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff_mod3 is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        D     : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end dff_mod3;

architecture Behavioral of dff_mod3 is
begin
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            Q <= '0';
        elsif rising_edge(CLK) then
            Q <= D;
        end if;
    end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mod3_next_state is
    Port (
        Q1, Q0, UP : in  STD_LOGIC;
        D1, D0     : out STD_LOGIC
    );
end mod3_next_state;

architecture Dataflow of mod3_next_state is
begin
    D1 <= ((not Q1) and Q0 and UP) or ((not Q1) and (not Q0) and (not UP));
    D0 <= ((not Q1) and (not Q0) and UP) or (Q1 and (not Q0) and (not UP));
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mod3_up_down_counter_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        UP    : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(1 downto 0)
    );
end mod3_up_down_counter_struct;

architecture Structural of mod3_up_down_counter_struct is
    component dff_mod3
        Port (CLK, RESET, D : in STD_LOGIC; Q : out STD_LOGIC);
    end component;
    component mod3_next_state
        Port (Q1, Q0, UP : in STD_LOGIC; D1, D0 : out STD_LOGIC);
    end component;

    signal q1, q0, d1, d0 : STD_LOGIC := '0';
begin
    NS:  mod3_next_state port map (Q1 => q1, Q0 => q0, UP => UP, D1 => d1, D0 => d0);
    FF1: dff_mod3        port map (CLK => CLK, RESET => RESET, D => d1, Q => q1);
    FF0: dff_mod3        port map (CLK => CLK, RESET => RESET, D => d0, Q => q0);
    Q <= q1 & q0;
end Structural;
