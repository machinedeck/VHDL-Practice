library ieee;
use ieee.std_logic_1164.all;

entity flipflop_tb is
end flipflop_tb;

architecture test_bench of flipflop_tb is
	signal td : std_logic;
	signal tq : std_logic;
	signal tc : std_logic := '0';
	
	component flipflop is
		port (
		din 		: in  std_logic;
		qin 		: out std_logic;
		clock_in 	: in  std_logic
		);
	end component;
	
begin
	dut : flipflop
	port map (
		din 		=> td,
		qin 		=> tq,
		clock_in 	=> tc
		);
	
	-- Clock
	clock_process : tc <= not tc after 40 ps;
	
	-- Stimulus
	stimulus_process : process
	begin
		td <= '0';
		wait for 10 ps;
		
		td <= '1';
		wait for 50 ps;
		
		td <= '0';
		wait for 100 ps;
		
		td <= '1';
		wait for 20 ps;
	
	end process;


end test_bench;