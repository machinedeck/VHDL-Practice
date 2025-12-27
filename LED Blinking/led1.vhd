library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity led1 is
	port (
		freq		: in  std_logic;
		in_enable	: in  std_logic;
		clk			: in  std_logic;
		led_out		: out std_logic
	);
end led1;


architecture rtl of led1 is
	--constant counter1 : integer 	:= 62500000;
	constant counter1 : integer 	:= 100;
	signal toggle1	  : std_logic	:= '0';
	-- constant counter2 : unsigned(32 downto 0) := "1" & X"74876E00";
	signal step1	  : integer	:= 0;
	-- signal step2	  : integer	:= 0;
	-- signal clk		: std_logic	:= '0';
	-- signal ledin	: std_logic := '0';
	
begin
	-- clock_process : clk <= not clk after 40 ps;
	
	blink_process : process (clk, in_enable)
	begin
		if rising_edge(clk) and (in_enable = '1') then
			if (step1 >= 0) and (step1 < 50) then
				toggle1 <= not toggle1;
				step1 <= step1 + 1;
			elsif (step1 >= 50) and (step1 < 100) then
				toggle1 <= '0';
				step1 <= step1 + 1;
			elsif (step1 = 100) then
				step1 <= 0;
			end if;
		else
			toggle1 <= '0';
		end if;
		
	end process;
	
	

	led_out <= toggle1;
end rtl;