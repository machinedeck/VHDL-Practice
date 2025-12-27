library ieee;
use ieee.std_logic_1164.all;

entity andgate is
	port (
	input_1, input_2 	: in  std_logic;
	and_result 		: out std_logic
	);
end andgate;

architecture rtl of andgate is
	-- signal and_gate : std_logic;
begin
	and_result <= input_1 and input_2;
end rtl;	
