LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE ieee.math_real.ALL;

----------------------------------------------------------------------------------------------------

PACKAGE fir_containers IS

  TYPE buffer4_16 IS ARRAY (0 TO 3)
  OF STD_LOGIC_VECTOR(15 DOWNTO 0);

END PACKAGE fir_containers;