LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

----------------------------------------------------------------------------------------------------

ENTITY poly_fir IS
  GENERIC (
    g_N_COEFFS : NATURAL := 4;
    g_N_BRANCHES : NATURAL := 4;
    g_DATA_WIDTH : NATURAL := 16;
    g_COEFF_WIDTH : NATURAL := 16;
    g_COEFFS_REAL : work.fir_containers.buffer4_16;
    g_COEFFS_IMAG : work.fir_containers.buffer4_16
  );
  PORT (
    clk : IN STD_LOGIC;
    en : IN STD_LOGIC;
    rst : IN STD_LOGIC;
    valid : IN STD_LOGIC;
    ready : IN STD_LOGIC;
    data_in_re : IN STD_LOGIC_VECTOR(g_DATA_WIDTH - 1 DOWNTO 0);
    data_in_im : IN STD_LOGIC_VECTOR(g_DATA_WIDTH - 1 DOWNTO 0)
  );
END ENTITY poly_fir;

----------------------------------------------------------------------------------------------------

ARCHITECTURE rtl OF poly_fir IS

  CONSTANT c_N_SUBCOEFFS : POSITIVE := g_N_COEFFS / g_N_BRANCHES;

  TYPE kernel_t IS ARRAY (0 TO g_N_COEFFS - 1)
  OF STD_LOGIC_VECTOR(g_COEFF_WIDTH - 1 DOWNTO 0);
  TYPE subkernel_t IS ARRAY (0 TO c_N_SUBCOEFFS)
  OF STD_LOGIC_VECTOR(g_COEFF_WIDTH - 1 DOWNTO 0);

BEGIN

END ARCHITECTURE rtl;