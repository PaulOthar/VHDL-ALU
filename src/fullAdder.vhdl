library IEEE;
use ieee.std_logic_1164.all;

entity full_adder is
    port (
        a : in std_logic;
        b : in std_logic;
        sum : out std_logic;

        cin : in std_logic;
        cout : out std_logic
    );
end full_adder;

architecture behavioral of full_adder is
begin
    sum <= (a xor b) xor cin;
    cout <= (a and b) or (cin and (a xor b));
end behavioral;