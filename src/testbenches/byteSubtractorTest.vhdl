library IEEE;
use ieee.std_logic_1164.all;

entity tb is
end tb;

architecture tb_runner of tb is
    signal a,b,sub : std_logic_vector(7 downto 0) := "00000000";
    signal cout : std_logic;

    component byte_subtractor
        port (
            a : in std_logic_vector(7 downto 0);
            b : in std_logic_vector(7 downto 0);
            sub : out std_logic_vector(7 downto 0);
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
    UUT: byte_subtractor port map (a => a, b => b, sub => sub, cout => cout);
    test_process : process
    begin
        a <= "00000000";
        b <= "00000000";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " - "  & vector_to_string(b) &  ") = " & vector_to_string(sub) & " -> " & std_logic'image(cout);

        a <= "01010101";
        b <= "10101010";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " - "  & vector_to_string(b) &  ") = " & vector_to_string(sub) & " -> " & std_logic'image(cout);

        a <= "00000011";
        b <= "00000101";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " - "  & vector_to_string(b) &  ") = " & vector_to_string(sub) & " -> " & std_logic'image(cout);

        a <= "00000101";
        b <= "00000011";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " - "  & vector_to_string(b) &  ") = " & vector_to_string(sub) & " -> " & std_logic'image(cout);

        wait;
    end process;
end tb_runner;