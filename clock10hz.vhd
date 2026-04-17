library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;

entity clock10hz is
    PORT (
	 clk_50   : IN STD_LOGIC;
	 clk_10hz   : BUFFER STD_LOGIC
    );
end clock10hz;

architecture impl_clock10hz of clock10hz is
signal counter : std_logic_vector(22 downto 0) := "00000000000000000000000";
signal output : std_logic := '0';
begin
	process(all) begin
		if (rising_edge(clk_50)) then
			if counter = "01001100010010110100000" then
				output <= not clk_10hz;
				counter <= (others => '0');
			else
				counter <= counter + '1';
			end if;
		end if;
	end process;
	
	clk_10hz <= output;

end impl_clock10hz;