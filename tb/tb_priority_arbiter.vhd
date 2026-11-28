library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_priority_arbiter is
end entity tb_priority_arbiter;

architecture test of tb_priority_arbiter is
    type grant_table is array (0 to 15) of std_logic_vector(3 downto 0);

    -- Indexed by the binary value of req. Request 3 has highest priority.
    constant expected_grants : grant_table := (
        "0000", "0001", "0010", "0010",
        "0100", "0100", "0100", "0100",
        "1000", "1000", "1000", "1000",
        "1000", "1000", "1000", "1000"
    );

    signal req   : std_logic_vector(3 downto 0) := (others => '0');
    signal grant : std_logic_vector(3 downto 0);
begin
    dut : entity work.priority_arbiter
        port map (req => req, grant => grant);

    stimulus : process
    begin
        for request_value in expected_grants'range loop
            req <= std_logic_vector(to_unsigned(request_value, req'length));
            wait for 10 ns;
            assert grant = expected_grants(request_value)
                report "Unexpected grant for request value " & integer'image(request_value)
                severity failure;
        end loop;

        report "All 16 request cases passed" severity note;
        wait;
    end process stimulus;
end architecture test;
