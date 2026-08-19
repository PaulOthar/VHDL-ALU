library IEEE;
use ieee.std_logic_1164.all;

entity byte_shift is
    port (
        byte_in : in std_logic_vector(7 downto 0);
        byte_out : out std_logic_vector(7 downto 0);
        mode : in std_logic
    );
end byte_shift;

architecture behavioral of byte_shift is
begin
    process(byte_in, mode)
    begin
        if mode = '1' then
            byte_out <= byte_in(6 downto 0) & '0';
        else
            byte_out <= '0' & byte_in(7 downto 1);
        end if;
    end process;
end behavioral;