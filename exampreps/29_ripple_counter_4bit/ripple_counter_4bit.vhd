-- 4-bit Asynchronous (Ripple) Up Counter
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_counter_4bit is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end ripple_counter_4bit;

architecture Behavioral of ripple_counter_4bit is
    signal q_reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    -- Stage 0 clocked by external CLK
    process(CLK, RESET)
    begin
        if (RESET = '1') then
            q_reg(0) <= '0';
        elsif falling_edge(CLK) then
            q_reg(0) <= not q_reg(0);
        end if;
    end process;

    -- Stages 1..3 clocked by falling edge of previous Q
    gen_stages: for i in 1 to 3 generate
        process(q_reg(i - 1), RESET)
        begin
            if (RESET = '1') then
                q_reg(i) <= '0';
            elsif falling_edge(q_reg(i - 1)) then
                q_reg(i) <= not q_reg(i);
            end if;
        end process;
    end generate;

    Q <= q_reg;
end Behavioral;
