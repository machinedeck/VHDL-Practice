library ieee;
use ieee.std_logic_1164.all;

entity led1_tb is
end led1_tb;

architecture test_bench of led1_tb is
	signal tb_freq 		: std_logic;
	signal tb_enable	: std_logic;
	signal tb_clk		: std_logic := '0';
	signal tb_led		: std_logic;
	
	component led1 is
		port (
		freq		: in  std_logic;
		in_enable	: in  std_logic;
		clk		: in  std_logic;
		led_out		: out std_logic
	);
	end component;
	
begin
	dut : led1
		port map (
			freq 		=> tb_freq,
			in_enable 	=> tb_enable,
			clk		=> tb_clk,
			led_out		=> tb_led			
		);
		
	-- Clock process
	clock_process : tb_clk <= not tb_clk after 20 ps;
	
	-- Stimulus
	stimulus_process : process
	begin
		--tb_freq <= '0';
		--tb_enable <= '0';
		--wait for 1000 ps;
		
		--tb_freq <= '1';
		--tb_enable <= '0';
		--wait for 1000 ps;
		
		tb_freq <= '0';
		tb_enable <= '1';
		wait for 4000 ps;

		tb_freq <= '0';
		tb_enable <= '0';
		wait for 4000 ps;
		
		--tb_freq <= '1';
		--tb_enable <= '1';
		--wait for 1000 ms;
		
	end process stimulus_process;

end test_bench;