-- ****************************************************
-- Created by: ACTgen 7.1.0.14
-- Date : Fri Jun 09 13:57:45 2006 
-- Parameters:
--   WIDTH:14
--   DIRECTION:UP
--   CLK_EDGE:RISE
--   CLR_POLARITY:2
--   PRE_POLARITY:2
--   EN_POLARITY:1
--   LD_POLARITY:1
--   TCNT_POLARITY:1
-- ****************************************************

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;

entity cnt14up_behave is
  port(Clock : in std_logic;
       Q : out std_logic_vector(13 downto 0);
       Enable : in std_logic;
       Sload : in std_logic;
       Data : in std_logic_vector(13 downto 0);
       Tcnt : out std_logic);
end cnt14up_behave;

architecture behavioral of cnt14up_behave is

  signal Qaux : UNSIGNED(13 downto 0);

begin

  process(Clock)
  begin

    if (Clock'event and Clock = '1') then
      if (Sload = '1') then
        Qaux <= UNSIGNED(Data);
      elsif (Enable = '1') then
        Qaux <= Qaux + 1;
      end if;
    end if;

  end process;

  Q <= std_logic_vector(Qaux);

  process(Qaux)
    variable aux : std_logic;
  begin

    aux := '1';
    for I in 0 to 13 loop
      if (Qaux(I) = '0') then
        aux := '0';
      end if;
    end loop;

    Tcnt <= aux;

  end process;

end behavioral;
