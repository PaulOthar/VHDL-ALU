library IEEE;
use ieee.std_logic_1164.all;

entity byte_adder is
    port (
        a : in std_logic_vector(7 downto 0); -- Primeira entrada de 8 bits
        b : in std_logic_vector(7 downto 0); -- Segunda entrada de 8 bits
        sum : out std_logic_vector(7 downto 0); -- Saída de 8 bits

        cin : in std_logic; -- Carry in de 1 bit
        cout : out std_logic -- Carry out de 1 bit
    );
end byte_adder;

architecture behavioral of byte_adder is
    signal c : std_logic_vector(7 downto 0); -- Carriers para transferir valor entre operações
    signal coutbffr : std_logic;

    component full_adder
        port (
            a : in std_logic;
            b : in std_logic;
            sum : out std_logic;

            cin : in std_logic;
            cout : out std_logic
        );
    end component;

begin
    LSB : full_adder port map (a(0), b(0), sum(0), cin, c(0));
    FA1 : full_adder port map (a(1), b(1), sum(1), c(0), c(1));
    FA2 : full_adder port map (a(2), b(2), sum(2), c(1), c(2));
    FA3 : full_adder port map (a(3), b(3), sum(3), c(2), c(3));
    FA4 : full_adder port map (a(4), b(4), sum(4), c(3), c(4));
    FA5 : full_adder port map (a(5), b(5), sum(5), c(4), c(5));
    FA6 : full_adder port map (a(6), b(6), sum(6), c(5), c(6));
    MSB : full_adder port map (a(7), b(7), sum(7), c(6), c(7));
    cout <= c(7);
end behavioral;