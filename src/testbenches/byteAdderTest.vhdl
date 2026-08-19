library IEEE;
use ieee.std_logic_1164.all;

entity tb is
end tb;

architecture tb_runner of tb is
    signal a,b,sum : std_logic_vector(7 downto 0) := "00000000";
    signal cin,cout : std_logic;

    component byte_adder
        port (
            a : in std_logic_vector(7 downto 0);
            b : in std_logic_vector(7 downto 0);
            sum : out std_logic_vector(7 downto 0);
            
            cin : in std_logic;
            cout : out std_logic
        );
    end component;

    -- Função simples para converter um vetor em string
    function vector_to_string(v : std_logic_vector) return string is
        variable result : string(1 to v'length);
    begin
        for i in 0 to v'length-1 loop
            if v(i) = '1' then
                result(v'length-i) := '1';
            else
                result(v'length-i) := '0';
            end if;
        end loop;
        return result;
    end function;

begin
    UUT: byte_adder port map (a => a, b => b,cin => cin, sum => sum, cout => cout);
    test_process : process
    begin
        a <= "00000000";
        b <= "00000000";
        cin <= '0';
        wait for 10 ns;
        report "Resultado (00000000 + 00000000 <- 0): " & vector_to_string(sum) & " -> " & std_logic'image(cout);

        a <= "01010101";
        b <= "10101010";
        cin <= '0';
        wait for 10 ns;
        report "Resultado (01010101 + 10101010 <- 0): " & vector_to_string(sum) & " -> " & std_logic'image(cout);

        a <= "11111111";
        b <= "11111111";
        cin <= '1';
        wait for 10 ns;
        report "Resultado (11111111 + 11111111 <- 1): " & vector_to_string(sum) & " -> " & std_logic'image(cout);

        wait;
    end process;
end tb_runner;