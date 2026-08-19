library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity byte_divider is
    port (
        a : in std_logic_vector(7 downto 0);
        b : in std_logic_vector(7 downto 0);
        quot : out std_logic_vector(7 downto 0);
        rest : out std_logic_vector(7 downto 0)
    );
end byte_divider;

architecture behavioral of byte_divider is
begin
    process(a,b)
    begin
        if b = "00000000" then
            quot <= "00000000";
            rest <= "00000000";
        else
            quot <= std_logic_vector(signed(a) / signed(b));
            rest <= std_logic_vector(signed(a) mod signed(b));
        end if;
    end process;
end behavioral;