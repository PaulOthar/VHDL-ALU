library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb is
end tb;

architecture tb_runner of tb is
    signal a,b : std_logic_vector(7 downto 0) := "00000000";
    signal product : std_logic_vector(15 downto 0) := "0000000000000000";

    component byte_multiplicator
        port (
            a : in std_logic_vector(7 downto 0);
            b : in std_logic_vector(7 downto 0);
            product : out std_logic_vector(15 downto 0)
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
    UUT: byte_multiplicator port map (a => a, b => b, product => product);
    test_process : process
    begin
        a <= "00000000";
        b <= "00000000";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " * "  & vector_to_string(b) &  ") = " & vector_to_string(product);

        a <= "01010101";
        b <= "10101010";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " * "  & vector_to_string(b) &  ") = " & vector_to_string(product);

        a <= "00000011";
        b <= "00000101";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " * "  & vector_to_string(b) &  ") = " & vector_to_string(product);

        a <= "00000101";
        b <= "00000011";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " * "  & vector_to_string(b) &  ") = " & vector_to_string(product);

        wait;
    end process;
end tb_runner;