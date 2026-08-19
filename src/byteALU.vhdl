library IEEE;
use ieee.std_logic_1164.all;

entity byte_alu is
    port (
        a : in std_logic_vector(7 downto 0);
        b : in std_logic_vector(7 downto 0);
        op : in std_logic_vector(1 downto 0);
        h : out std_logic_vector(7 downto 0);
        l : out std_logic_vector(7 downto 0)
    );
end byte_alu;

architecture behavioral of byte_alu is

    component byte_adder
        port (
            a : in std_logic_vector(7 downto 0);
            b : in std_logic_vector(7 downto 0);
            sum : out std_logic_vector(7 downto 0);
            
            cin : in std_logic;
            cout : out std_logic
        );
    end component;

    component byte_subtractor
        port (
            a : in std_logic_vector(7 downto 0);
            b : in std_logic_vector(7 downto 0);
            sub : out std_logic_vector(7 downto 0);
            cout : out std_logic
        );
    end component;

    component byte_multiplicator
        port (
            a : in std_logic_vector(7 downto 0);
            b : in std_logic_vector(7 downto 0);
            product : out std_logic_vector(15 downto 0)
        );
    end component;

    component byte_divider
        port (
            a : in std_logic_vector(7 downto 0);
            b : in std_logic_vector(7 downto 0);
            quot : out std_logic_vector(7 downto 0);
            rest : out std_logic_vector(7 downto 0)
        );
    end component;

    signal sum,sub,quot,rest : std_logic_vector(7 downto 0) := "00000000";
    signal product : std_logic_vector(15 downto 0) := "0000000000000000";
    signal sum_cout, sub_cout : std_logic := '0';
begin
    add_inst : byte_adder port map (a => a, b => b, sum => sum, cin => '0',cout => sum_cout);
    sub_inst : byte_subtractor port map (a => a, b => b, sub => sub, cout => sub_cout);
    mul_inst : byte_multiplicator port map (a => a, b => b, product => product);
    div_inst : byte_divider port map (a => a, b => b, quot => quot, rest => rest);

    process (op, sum, sub, quot, rest, product)
    begin
        case op is
            when "00" =>
                h <= "0000000" & sum_cout;
                l <= sum;
            when "01" =>
                h <= "0000000" & sub_cout;
                l <= sub;
            when "10" =>
                h <= product(15 downto 8);
                l <= product(7 downto 0);
            when others => -- 11
                h <= rest;
                l <= quot;
        end case;
    end process;

end behavioral;