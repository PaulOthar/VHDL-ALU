library IEEE;
use ieee.std_logic_1164.all;

entity tb is
end tb;

architecture tb_runner of tb is
    signal a,b,cin : std_logic := '0';
    signal sum,cout : std_logic;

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
    UUT: full_adder port map (a => a, b => b,cin => cin, sum => sum, cout => cout);
    test_process : process
    begin
        a <= '0';
        b <= '0';
        cin <= '0';
        wait for 10 ns;
        report "Resultado (0+0 <- 0): " & std_logic'image(sum) & " -> " & std_logic'image(cout);

        a <= '1';
        b <= '0';
        cin <= '0';
        wait for 10 ns;
        report "Resultado (1+0 <- 0): " & std_logic'image(sum) & " -> " & std_logic'image(cout);

        a <= '1';
        b <= '1';
        cin <= '0';
        wait for 10 ns;
        report "Resultado (1+1 <- 0): " & std_logic'image(sum) & " -> " & std_logic'image(cout);

        wait;
    end process;
end tb_runner;