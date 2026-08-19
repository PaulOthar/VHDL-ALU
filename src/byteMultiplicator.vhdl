library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity byte_multiplicator is
    port (
        a : in std_logic_vector(7 downto 0);
        b : in std_logic_vector(7 downto 0);
        product : out std_logic_vector(15 downto 0)
    );
end byte_multiplicator;

architecture behavioral of byte_multiplicator is
    signal buffr : signed(15 downto 0);
begin
    product <= std_logic_vector((signed(a) * signed(b)));
end behavioral;