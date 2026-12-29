library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package dut_pkg is

	-- Constants
	constant DATA_WIDTH : positive := 32;
	constant ADDR_WIDTH : positive := 16;

	component por_sync is
		port (
			clk_h : in std_ulogic;
			por_l : in std_ulogic;
			rst_l : out std_ulogic
		);
	end component por_sync;
end package;
