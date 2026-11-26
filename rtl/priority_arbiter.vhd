library ieee;
use ieee.std_logic_1164.all;

entity priority_arbiter is
    port (
        req   : in  std_logic_vector(3 downto 0);
        grant : out std_logic_vector(3 downto 0)
    );
end entity priority_arbiter;

architecture rtl of priority_arbiter is
begin
    grant <= "1000" when req(3) = '1' else
             "0100" when req(2) = '1' else
             "0010" when req(1) = '1' else
             "0001" when req(0) = '1' else
             "0000";
end architecture rtl;
