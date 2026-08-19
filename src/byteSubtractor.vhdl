library IEEE;
use ieee.std_logic_1164.all;

entity byte_subtractor is
    port (
        a : in std_logic_vector(7 downto 0); -- Primeira entrada de 8 bits
        b : in std_logic_vector(7 downto 0); -- Segunda entrada de 8 bits
        sub : out std_logic_vector(7 downto 0); -- Saída de 8 bits
        cout : out std_logic -- Carry out de 1 bit
    );
end byte_subtractor;

architecture behavioral of byte_subtractor is
    component byte_adder
        port (
            a : in std_logic_vector(7 downto 0);
            b : in std_logic_vector(7 downto 0);
            sum : out std_logic_vector(7 downto 0);
            
            cin : in std_logic;
            cout : out std_logic
        );
    end component;
    signal temp_b : std_logic_vector(7 downto 0);
begin
    temp_b <= not b;
    byte_adder_inst : byte_adder port map(a, temp_b, sub, '1', cout);
end behavioral;