library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;

entity compteurMod10 is
    PORT (
          clk   : IN STD_LOGIC;
			 rst : IN STD_LOGIC;
			 Qa : out std_LOGIC;
			 Qb : out std_LOGIC;
			 Qc : out std_LOGIC;
			 Qd : out std_LOGIC
    );
end compteurMod10;

architecture impl_cmpt10 of compteurMod10 is
signal count: STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
begin
process(all) begin
	
			if (clk'event(clk) and clk = '0') then
				if count >= "1001" then count <= ( others => '0' );
				else count <= count + "0001";
				end if;
			end if;
			if  (rst = '1')then
				count <= "0000";
			end if;
	
end process;
	Qd <=  count(3);
	Qc <=  count(2);
	Qb <=  count(1);
	Qa <=  count(0);
end impl_cmpt10;