library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb is
end tb;

architecture tb_runner of tb is
    signal op : std_logic_vector(1 downto 0) := "00";
    signal a,b,h,l : std_logic_vector(7 downto 0) := "00000000";

    component byte_alu
        port (
            a : in std_logic_vector(7 downto 0);
            b : in std_logic_vector(7 downto 0);
            op : in std_logic_vector(1 downto 0);
            h : out std_logic_vector(7 downto 0);
            l : out std_logic_vector(7 downto 0)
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
    UUT: byte_alu port map (a => a, b => b, op => op, h => h, l => l);
    test_process : process
    begin
        a <= "00000000";
        b <= "00000000";
        op <= "00";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " + "  & vector_to_string(b) &  ") = " & vector_to_string(h) & "|" & vector_to_string(l);

        a <= "01010101";
        b <= "10101010";
        op <= "00";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " + "  & vector_to_string(b) &  ") = " & vector_to_string(h) & "|" & vector_to_string(l);

        a <= "11111111";
        b <= "11111111";
        op <= "00";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " + "  & vector_to_string(b) &  ") = " & vector_to_string(h) & "|" & vector_to_string(l);

        a <= "00000011";
        b <= "00000101";
        op <= "01";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " - "  & vector_to_string(b) &  ") = " & vector_to_string(h) & "|" & vector_to_string(l);

        a <= "00000101";
        b <= "00000011";
        op <= "01";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " - "  & vector_to_string(b) &  ") = " & vector_to_string(h) & "|" & vector_to_string(l);

        a <= "00000011";
        b <= "00000101";
        op <= "10";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " * "  & vector_to_string(b) &  ") = " & vector_to_string(h) & "|" & vector_to_string(l);

        a <= "00000101";
        b <= "00000011";
        op <= "10";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " * "  & vector_to_string(b) &  ") = " & vector_to_string(h) & "|" & vector_to_string(l);

        a <= "00010100";
        b <= "00000000";
        op <= "11";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " / "  & vector_to_string(b) &  ") = " & vector_to_string(h) & "|" & vector_to_string(l);

        a <= "00010100";
        b <= "00000101";
        op <= "11";
        wait for 10 ns;
        report "Resultado (" & vector_to_string(a) & " / "  & vector_to_string(b) &  ") = " & vector_to_string(h) & "|" & vector_to_string(l);

        wait;
    end process;
end tb_runner;