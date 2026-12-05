-- 2025 Paper Q4(b) - 8-to-1 Multiplexer (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux2to1_comp is
    Port (
        D0 : in  STD_LOGIC;
        D1 : in  STD_LOGIC;
        S  : in  STD_LOGIC;
        Y  : out STD_LOGIC
    );
end mux2to1_comp;

architecture Dataflow of mux2to1_comp is
begin
    Y <= (D0 and (not S)) or (D1 and S);
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_8to1_struct is
    Port (
        I : in  STD_LOGIC_VECTOR(7 downto 0);
        S : in  STD_LOGIC_VECTOR(2 downto 0);
        Y : out STD_LOGIC
    );
end mux_8to1_struct;

architecture Structural of mux_8to1_struct is
    component mux2to1_comp
        Port (D0, D1, S : in STD_LOGIC; Y : out STD_LOGIC);
    end component;

    signal m01, m23, m45, m67 : STD_LOGIC;
    signal m03, m47           : STD_LOGIC;
begin
    -- Stage 0 (select S(0))
    M0: mux2to1_comp port map (D0 => I(0), D1 => I(1), S => S(0), Y => m01);
    M1: mux2to1_comp port map (D0 => I(2), D1 => I(3), S => S(0), Y => m23);
    M2: mux2to1_comp port map (D0 => I(4), D1 => I(5), S => S(0), Y => m45);
    M3: mux2to1_comp port map (D0 => I(6), D1 => I(7), S => S(0), Y => m67);

    -- Stage 1 (select S(1))
    M4: mux2to1_comp port map (D0 => m01, D1 => m23, S => S(1), Y => m03);
    M5: mux2to1_comp port map (D0 => m45, D1 => m67, S => S(1), Y => m47);

    -- Stage 2 (select S(2))
    M6: mux2to1_comp port map (D0 => m03, D1 => m47, S => S(2), Y => Y);
end Structural;
