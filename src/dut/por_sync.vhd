
library ieee;
use ieee.std_logic_1164.all;

entity por_sync is
	port (
		clk_h : in std_ulogic;
		por_l : in std_ulogic;
		rst_l : out std_ulogic
	);
end entity por_sync;

architecture rtl of por_sync is
	signal d1, q1 : std_ulogic;
	signal d2, q2 : std_ulogic;
begin
	comb_proc : process(all) begin
		d1 <= '1';
		d2 <= q1;
	end process;

	process(clk_h) begin
		if por_l = '0' then
			q1 <= '0';
			q2 <= '0';
		elsif rising_edge(clk_h) then
			q1 <= d1;
			q2 <= d2;
		end if;
	end process;

	rst_l <= q2;
end architecture;
