library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.fir_containers.all;

----------------------------------------------------------------------------------------------------

entity fir_shifter4 is
  generic (
    g_DATA_WIDTH : positive := 16
  );
  port (
    clk        : in std_logic;
    data_in    : in std_logic_vector(g_DATA_WIDTH - 1 downto 0);
    buf        : out buffer4_16;
    data_delay : out std_logic_vector(g_DATA_WIDTH - 1 downto 0)
  );
end entity fir_shifter4;

----------------------------------------------------------------------------------------------------

architecture rtl of fir_shifter4 is

  constant c_NTAPS : integer := 4;

  type chain_t is array (0 to c_NTAPS - 1)
  of std_logic_vector(g_DATA_WIDTH - 1 downto 0);

  signal shiftreg : chain_t;

begin

  proc_shift : process (clk) is
  begin
    if (rising_edge(clk)) then
      shiftreg(0) <= data_in;

      gen_shift : for i in 0 to c_NTAPS - 2 loop
        shiftreg(i + 1) <= shiftreg(i);
      end loop gen_shift;
    end if;
  end process proc_shift;

  data_delay <= shiftreg(c_NTAPS - 1);

  gen_buffer : for i in 0 to c_NTAPS - 1 generate
    buf(i) <= shiftreg(i);
  end generate gen_buffer;

end architecture rtl;

----------------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

----------------------------------------------------------------------------------------------------

entity fir_systolic_element is
  generic (
    g_DATA_WIDTH : natural := 16
  );
  port (
    clk : in std_logic;

    coeff_in : in std_logic_vector(g_DATA_WIDTH - 1 downto 0);
    data_in  : in std_logic_vector(g_DATA_WIDTH - 1 downto 0);

    carry_in  : in std_logic_vector(2 * g_DATA_WIDTH - 1 downto 0);
    carry_out : out std_logic_vector(2 * g_DATA_WIDTH - 1 downto 0)
  );
end entity fir_systolic_element;

----------------------------------------------------------------------------------------------------

architecture rtl of fir_systolic_element is

  signal data, coeff  : signed(g_DATA_WIDTH - 1 downto 0);
  signal prod, carry  : signed(2 * g_DATA_WIDTH - 1 downto 0);
  signal sum, sum_out : signed(2 * g_DATA_WIDTH - 1 downto 0);

begin

  proc_systolic_element : process (clk) is
  begin
    if (rising_edge(clk)) then
      data  <= signed(data_in);
      coeff <= signed(coeff_in);
      carry <= signed(carry_in);
      prod  <= data * coeff;
      sum   <= resize(carry, 2 * g_DATA_WIDTH)
        + resize(prod, 2 * g_DATA_WIDTH);
      sum_out <= sum;
    end if;
  end process proc_systolic_element;

  carry_out <= std_logic_vector(sum_out);

end architecture rtl;

----------------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.fir_containers.all;

----------------------------------------------------------------------------------------------------

entity fir_generic_top is
  generic (
    g_DATA_WIDTH : positive := 16;
    g_OUT_WIDTH  : positive := 32;
    g_NTAPS      : positive := 4
  );
  port (
    clk         : in std_logic;
    data_in     : in std_logic_vector(g_DATA_WIDTH - 1 downto 0);
    data_out    : out std_logic_vector(g_OUT_WIDTH - 1 downto 0);
    shifter_out : out std_logic_vector(g_DATA_WIDTH - 1 downto 0)
  );
end entity fir_generic_top;

----------------------------------------------------------------------------------------------------

architecture rtl of fir_generic_top is

  type coeff_array_t is array (0 to g_NTAPS - 1)
  of std_logic_vector(g_DATA_WIDTH - 1 downto 0);
  type prod_array_t is array (0 to g_NTAPS - 1)
  of std_logic_vector(g_OUT_WIDTH - 1 downto 0);

  constant c_COEFF : coeff_array_t :=
  (
  std_logic_vector(to_signed(3, g_DATA_WIDTH)),
  std_logic_vector(to_signed(18, g_DATA_WIDTH)),
  std_logic_vector(to_signed(-100, g_DATA_WIDTH)),
  std_logic_vector(to_signed(1, g_DATA_WIDTH))
  );

  signal prods         : prod_array_t;
  signal shifter_store : buffer4_16 := (others => (others => '0'));

  constant c_ZERO_PROD : std_logic_vector(g_OUT_WIDTH - 1 downto 0)
  := (others => '0');

begin

  shifter0 : entity work.fir_shifter4
    generic map(
      g_DATA_WIDTH => g_DATA_WIDTH
    )
    port map
    (
      clk        => clk,
      data_in    => data_in,
      buf        => shifter_store,
      data_delay => shifter_out
    );

  gen_systolic : for i in 0 to g_NTAPS - 1 generate

    gen_tile0 : if (i = 0) generate
      element0 : entity work.fir_systolic_element
        generic map(
          g_DATA_WIDTH => g_DATA_WIDTH
        )
        port map
        (
          clk       => clk,
          coeff_in  => c_COEFF(i),
          data_in   => data_in,
          carry_in  => c_ZERO_PROD,
          carry_out => prods(i)
        );
    end generate gen_tile0;

    gen_tilen : if (i /= g_NTAPS - 1) and (i /= 0) generate
      elementn : entity work.fir_systolic_element
        generic map(
          g_DATA_WIDTH => g_DATA_WIDTH
        )
        port map
        (
          clk       => clk,
          coeff_in  => c_COEFF(i),
          data_in   => shifter_store(i),
          carry_in  => prods(i - 1),
          carry_out => prods(i)
        );
    end generate gen_tilen;

    gen_tile_last : if (i = g_NTAPS - 1) generate
      element_last : entity work.fir_systolic_element
        generic map(
          g_DATA_WIDTH => g_DATA_WIDTH
        )
        port map
        (
          clk       => clk,
          coeff_in  => c_COEFF(i),
          data_in   => shifter_store(i),
          carry_in  => prods(i - 1),
          carry_out => data_out
        );
    end generate gen_tile_last;

  end generate gen_systolic;

end architecture rtl;