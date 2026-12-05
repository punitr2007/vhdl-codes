-- 2023 Paper Q4(b) - Half Adder (Structural Modeling)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity xor2_gate is
    Port (
        X : in  STD_LOGIC;
        Y : in  STD_LOGIC;
        Z : out STD_LOGIC
    );
end xor2_gate;

architecture Dataflow of xor2_gate is
begin
    Z <= X xor Y;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity and2_gate is
    Port (
        X : in  STD_LOGIC;
        Y : in  STD_LOGIC;
        Z : out STD_LOGIC
    );
end and2_gate;

architecture Dataflow of and2_gate is
begin
    Z <= X and Y;
end Dataflow;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_adder_struct is
    Port (
        A : in  STD_LOGIC;
        B : in  STD_LOGIC;
        S : out STD_LOGIC;
        C : out STD_LOGIC
    );
end half_adder_struct;

architecture Structural of half_adder_struct is
    component xor2_gate
        Port (
            X : in  STD_LOGIC;
            Y : in  STD_LOGIC;
            Z : out STD_LOGIC
        );
    end component;

    component and2_gate
        Port (
            X : in  STD_LOGIC;
            Y : in  STD_LOGIC;
            Z : out STD_LOGIC
        );
    end component;
begin
    U1: xor2_gate port map (X => A, Y => B, Z => S);
    U2: and2_gate port map (X => A, Y => B, Z => C);
end Structural;
