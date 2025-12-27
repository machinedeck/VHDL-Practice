library ieee;
use ieee.std_logic_1164.all;

entity andgate_tb is
end andgate_tb;

architecture test_bench of andgate_tb is
	signal tb_1 	 : std_logic;
	signal tb_2		 : std_logic;
	signal tb_result : std_logic;
	signal clock	 : std_logic := '0';
	
	component andgate is
		port (
			input_1, input_2 : in  std_logic;
			and_result	 : out std_logic
		);
	end component;
begin
	-- Instantiate DUT
	dut : andgate
		port map (
			input_1 	=> tb_1,
			input_2 	=> tb_2,
			and_result  => tb_result
		);
		
	-- Clock
	-- clock_process : process
	-- begin
	clock_process : clock <= not clock after 10 ns;
	-- end process;
	
	-- Stimulus
	stimulus_process : process
	begin
		-- Case 1
		tb_1 <= '0';
		tb_2 <= '0';
		wait for 20 ns;
		
		-- Case 2
		tb_1 <= '1';
		tb_2 <= '0';
		wait for 20 ns;
		
		-- Case 3
		tb_1 <= '0';
		tb_2 <= '1';
		wait for 20 ns;
		
		-- Case 4
		tb_1 <= '1';
		tb_2 <= '1';
		wait for 20 ns;
	end process;
	
end test_bench;	
