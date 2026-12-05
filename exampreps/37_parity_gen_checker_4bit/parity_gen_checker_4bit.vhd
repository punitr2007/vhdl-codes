-- 4-bit Even/Odd Parity Generator & Checker (Unit 1 + Unit 4)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity parity_gen_checker_4bit is
    Port (
        D      : in  STD_LOGIC_VECTOR(3 downto 0);
        P_IN   : in  STD_LOGIC; -- Received parity bit for checker
        P_EVEN : out STD_LOGIC; -- Even parity bit generated from D
        P_ODD  : out STD_LOGIC; -- Odd parity bit generated from D
        ERR_EV : out STD_LOGIC  -- '1' if even-parity check detects error
    );
end parity_gen_checker_4bit;

architecture Dataflow of parity_gen_checker_4bit is
    signal xor_all : STD_LOGIC;
begin
    xor_all <= D(3) xor D(2) xor D(1) xor D(0);
    P_EVEN  <= xor_all;
    P_ODD   <= not xor_all;
    ERR_EV  <= xor_all xor P_IN;
end Dataflow;
