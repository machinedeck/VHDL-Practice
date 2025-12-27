-- Register/Flip-Flop gate
library ieee;
use ieee.std_logic_1164.all;

entity flipflop is
	port (
		-- D
		din 		: in 	std_logic;
		-- Q
		qin 		: out 	std_logic;
		-- Clock
		clock_in 	: in	std_logic
	);
end flipflop;

architecture rtl of flipflop is

begin
	process (clock_in)
	begin
		if rising_edge(clock_in) then
			qin <= din;		
		end if;
	end process;
end rtl;