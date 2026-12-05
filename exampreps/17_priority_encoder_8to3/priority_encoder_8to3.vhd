library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity priority_encoder_8to3 is
    Port (
        D     : in  STD_LOGIC_VECTOR(7 downto 0);
        Y     : out STD_LOGIC_VECTOR(2 downto 0);
        VALID : out STD_LOGIC
    );
end priority_encoder_8to3;

architecture Behavioral of priority_encoder_8to3 is
begin
    process(D)
    begin
        VALID <= '1';
        if    D(7) = '1' then Y <= "111";
        elsif D(6) = '1' then Y <= "110";
        elsif D(5) = '1' then Y <= "101";
        elsif D(4) = '1' then Y <= "100";
        elsif D(3) = '1' then Y <= "011";
        elsif D(2) = '1' then Y <= "010";
        elsif D(1) = '1' then Y <= "001";
        elsif D(0) = '1' then Y <= "000";
        else
            Y     <= "000";
            VALID <= '0';
        end if;
    end process;
end Behavioral;
