library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity cla_adder_4bit_behav is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end cla_adder_4bit_behav;

architecture Behavioral of cla_adder_4bit_behav is
begin
    process(A, B, CIN)
        variable p_v, g_v : STD_LOGIC_VECTOR(3 downto 0);
        variable c_v      : STD_LOGIC_VECTOR(4 downto 0);
    begin
        c_v(0) := CIN;
        for i in 0 to 3 loop
            p_v(i)   := A(i) xor B(i);
            g_v(i)   := A(i) and B(i);
            c_v(i+1) := g_v(i) or (p_v(i) and c_v(i));
            SUM(i)   <= p_v(i) xor c_v(i);
        end loop;
        COUT <= c_v(4);
    end process;
end Behavioral;
