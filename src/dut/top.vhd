
library ieee;
use ieee.std_logic_1164.all;

library dut_lib;
use dut_lib.dut_pkg;

entity top is
	port (
		i_osc_h : in std_ulogic;
		i_por_l : in std_ulogic;
		o_clk_h : out std_ulogic
	);
end entity top;

architecture structural of top is
	signal rst_l : std_ulogic;
begin
	u_por : component dut_pkg.por_sync
		port map (
			clk_h => i_osc_h,
			por_l => i_por_l,
			rst_l => rst_l
		);

	o_clk_h <= '0';
end architecture;
