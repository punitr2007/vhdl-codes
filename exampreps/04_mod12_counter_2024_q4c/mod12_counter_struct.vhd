-- 2024 Paper Q4(c) - Synchronous Mod-12 Up Counter (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mod12_dff is
    Port (
        D     : in  STD_LOGIC;
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC
    );
end mod12_dff;

architecture Behavioral of mod12_dff is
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

entity mod12_inv is
    Port (A : in STD_LOGIC; Y : out STD_LOGIC);
end mod12_inv;

architecture Dataflow of mod12_inv is
begin
    Y <= not A;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mod12_and2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end mod12_and2;

architecture Dataflow of mod12_and2 is
begin
    Y <= A and B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mod12_xor2 is
    Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
end mod12_xor2;

architecture Dataflow of mod12_xor2 is
begin
    Y <= A xor B;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mod12_counter_struct is
    Port (
        CLK   : in  STD_LOGIC;
        RESET : in  STD_LOGIC;
        Q     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end mod12_counter_struct;

architecture Structural of mod12_counter_struct is
    component mod12_dff
        Port (D, CLK, RESET : in STD_LOGIC; Q : out STD_LOGIC);
    end component;

    component mod12_inv
        Port (A : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component mod12_and2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    component mod12_xor2
        Port (A, B : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal q_int  : STD_LOGIC_VECTOR(3 downto 0);
    signal d_int  : STD_LOGIC_VECTOR(3 downto 0);
    signal inc    : STD_LOGIC_VECTOR(3 downto 0);
    signal c1, c2 : STD_LOGIC;
    signal nq2    : STD_LOGIC;
    signal tc_a, tc_b, tc, n_tc : STD_LOGIC;
begin
    -- Terminal count detection: q_int = "1011" (11)
    INV_Q2: mod12_inv  port map (A => q_int(2), Y => nq2);
    AND_TA: mod12_and2 port map (A => q_int(3), B => nq2,      Y => tc_a);
    AND_TB: mod12_and2 port map (A => q_int(1), B => q_int(0), Y => tc_b);
    AND_TC: mod12_and2 port map (A => tc_a,     B => tc_b,     Y => tc);
    INV_TC: mod12_inv  port map (A => tc,       Y => n_tc);

    -- Binary incrementer
    INV_0: mod12_inv  port map (A => q_int(0), Y => inc(0));
    XOR_1: mod12_xor2 port map (A => q_int(1), B => q_int(0), Y => inc(1));

    AND_C1: mod12_and2 port map (A => q_int(1), B => q_int(0), Y => c1);
    XOR_2:  mod12_xor2 port map (A => q_int(2), B => c1,       Y => inc(2));

    AND_C2: mod12_and2 port map (A => q_int(2), B => c1,       Y => c2);
    XOR_3:  mod12_xor2 port map (A => q_int(3), B => c2,       Y => inc(3));

    -- Mask incrementer when terminal count = 11
    AND_D0: mod12_and2 port map (A => inc(0), B => n_tc, Y => d_int(0));
    AND_D1: mod12_and2 port map (A => inc(1), B => n_tc, Y => d_int(1));
    AND_D2: mod12_and2 port map (A => inc(2), B => n_tc, Y => d_int(2));
    AND_D3: mod12_and2 port map (A => inc(3), B => n_tc, Y => d_int(3));

    -- 4 D Flip-Flops
    FF0: mod12_dff port map (D => d_int(0), CLK => CLK, RESET => RESET, Q => q_int(0));
    FF1: mod12_dff port map (D => d_int(1), CLK => CLK, RESET => RESET, Q => q_int(1));
    FF2: mod12_dff port map (D => d_int(2), CLK => CLK, RESET => RESET, Q => q_int(2));
    FF3: mod12_dff port map (D => d_int(3), CLK => CLK, RESET => RESET, Q => q_int(3));

    Q <= q_int;
end Structural;
