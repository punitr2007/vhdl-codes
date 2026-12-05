-- 4-bit Even/Odd Parity Generator & Checker (Behavioral Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity parity_gen_checker_4bit_behav is
    Port (
        D      : in  STD_LOGIC_VECTOR(3 downto 0);
        P_IN   : in  STD_LOGIC;
        P_EVEN : out STD_LOGIC;
        P_ODD  : out STD_LOGIC;
        ERR_EV : out STD_LOGIC
    );
end parity_gen_checker_4bit_behav;

architecture Behavioral of parity_gen_checker_4bit_behav is
begin
    process(D, P_IN)
        variable p : STD_LOGIC;
    begin
        p := '0';
        for i in 0 to 3 loop
            p := p xor D(i);
        end loop;
        P_EVEN <= p;
        P_ODD  <= not p;
        ERR_EV <= p xor P_IN;
    end process;
end Behavioral;
