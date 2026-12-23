--==================================================================================================
--! @brief Even-symmetric FIR systolic filter building blocks
--==================================================================================================

library ieee;
use ieee.std_logic_1164.all;

----------------------------------------------------------------------------------------------------

entity sfir_shifter is
  generic (
    DSIZE : natural := 16;
    NBTAP : natural := 4
  );
  port (
    clk     : in std_logic;
    datain  : in std_logic_vector(DSIZE - 1 downto 0);
    dataout : out std_logic_vector(DSIZE - 1 downto 0)
  );
end entity sfir_shifter;

----------------------------------------------------------------------------------------------------

architecture rtl of sfir_shifter is

  type chain_t is array (0 to 2 * NBTAP - 1)
  of std_logic_vector(DSIZE - 1 downto 0);

  signal tmp : chain_t;

begin

  proc_shift : process (clk) is
  begin
    if (rising_edge(clk)) then
      tmp(0) <= datain;

      gen_shift : for i in 0 to 2 * NBTAP - 2 loop
        tmp(i + 1) <= tmp(i);
      end loop gen_shift;
    end if;
  end process proc_shift;

  dataout <= tmp(2 * NBTAP - 1);

end architecture rtl;

----------------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

----------------------------------------------------------------------------------------------------

entity sfir_even_symmetric_systolic_element is
  generic (
    DSIZE : natural := 16
  );
  port (
    clk      : in std_logic;
    coeffin  : in std_logic_vector(DSIZE - 1 downto 0);
    datain   : in std_logic_vector(DSIZE - 1 downto 0);
    datazin  : in std_logic_vector(DSIZE - 1 downto 0);
    cascin   : in std_logic_vector(2 * DSIZE - 1 downto 0);
    cascdata : out std_logic_vector(DSIZE - 1 downto 0);
    cascout  : out std_logic_vector(2 * DSIZE - 1 downto 0)
  );
end entity sfir_even_symmetric_systolic_element;

----------------------------------------------------------------------------------------------------

architecture rtl of sfir_even_symmetric_systolic_element is

  signal coeff, data, dataz, datatwo : signed(DSIZE - 1 downto 0);
  signal preadd                      : signed(DSIZE downto 0);
  signal product, cascouttmp         : signed(2 * DSIZE - 1 downto 0);

begin

  proc_systolic_element : process (clk) is
  begin
    if (rising_edge(clk)) then
      coeff   <= signed(coeffin);
      data    <= signed(datain);
      datatwo <= data;
      dataz   <= signed(datazin);
      preadd  <= resize(datatwo, DSIZE + 1)
        + resize(dataz, DSIZE + 1);
      product    <= preadd * coeff;
      cascouttmp <= product + signed(cascin);
    end if;
  end process proc_systolic_element;

  cascout  <= std_logic_vector(cascouttmp);
  cascdata <= std_logic_vector(datatwo);

end architecture rtl;

----------------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

----------------------------------------------------------------------------------------------------

entity sfir_even_symmetric_systolic_top is
  generic (
    NBTAP : natural := 4;
    DSIZE : natural := 16;
    PSIZE : natural := 32
  );
  port (
    clk    : in std_logic;
    datain : in std_logic_vector(DSIZE - 1 downto 0);
    firout : out std_logic_vector(PSIZE - 1 downto 0)
  );
end entity sfir_even_symmetric_systolic_top;

----------------------------------------------------------------------------------------------------

architecture rtl of sfir_even_symmetric_systolic_top is

  type dtab_t is array (0 to NBTAP - 1)
  of std_logic_vector(DSIZE - 1 downto 0);
  type htab_t is array (0 to NBTAP - 1)
  of std_logic_vector(0 to DSIZE - 1);
  type ptab_t is array (0 to NBTAP - 1)
  of std_logic_vector(PSIZE - 1 downto 0);

  signal arraydata, dataz : dtab_t;
  signal arrayprod        : ptab_t;
  signal shifterout       : std_logic_vector(DSIZE - 1 downto 0);

  constant c_HTAB : htab_t :=
  (
  std_logic_vector(to_signed(63, DSIZE)),
  std_logic_vector(to_signed(18, DSIZE)),
  std_logic_vector(to_signed(-100, DSIZE)),
  std_logic_vector(to_signed(1, DSIZE))
  );
  constant c_ZERO_PSIZE : std_logic_vector(PSIZE - 1 downto 0)
  := (others => '0');

begin

  firout <= arrayprod(NBTAP - 1);

  shifter_u0 : entity work.sfir_shifter
    generic map(
      DSIZE => DSIZE,
      NBTAP => NBTAP
    )
    port map
    (
      clk     => clk,
      datain  => datain,
      dataout => shifterout
    );

  gen_systolic : for i in 0 to NBTAP - 1 generate

    gen_tile0 : if (i = 0) generate
      element_u0 : entity work.sfir_even_symmetric_systolic_element
        generic map(
          DSIZE => DSIZE
        )
        port map
        (
          clk      => clk,
          coeffin  => c_HTAB(i),
          datain   => datain,
          datazin  => shifterout,
          cascin   => c_ZERO_PSIZE,
          cascdata => arraydata(i),
          cascout  => arrayprod(i)
        );
    end generate gen_tile0;

    gen_tilen : if (i /= 0) generate
      element_ui : entity work.sfir_even_symmetric_systolic_element
        generic map(
          DSIZE => DSIZE
        )
        port map
        (
          clk      => clk,
          coeffin  => c_HTAB(i),
          datain   => arraydata(i - 1),
          datazin  => shifterout,
          cascin   => arrayprod(i - 1),
          cascdata => arraydata(i),
          cascout  => arrayprod(i)
        );
    end generate gen_tilen;

  end generate gen_systolic;

end architecture rtl;