--==================================================================================================
--! @brief fir_generic_top testbench
--! @file fir_tb.vhdl
--! @details
--! Drives fir_generic_top with known stimuli and checks the output against the coefficients the
--! DUT is built with (3, 18, -100, 1):
--!   - zero_input:       an all-zero input gives an all-zero output
--!   - impulse_response: a one-cycle impulse of 1 gives the coefficients, in order, on data_out
--!   - impulse_sum:      the sum of the impulse response equals the sum of the coefficients
--!   - scaled_impulse:   an impulse of amplitude k gives k times the coefficients (linearity)
--==================================================================================================

library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;

library vunit_lib;
  context vunit_lib.vunit_context;

-- SPDX-FileCopyrightText: 2026 CERN
--
-- SPDX-License-Identifier: CERN-OHL-W-2.0

entity fir_tb is
  generic (
    RUNNER_CFG : string
  );
end entity fir_tb;

architecture sim of fir_tb is

  constant c_DSIZE      : natural := 16;
  constant c_PSIZE      : natural := 32;
  constant c_NBTAP      : natural := 4;
  constant c_CLK_PERIOD : time    := 50 ns;

  --! cycles to record after the stimulus: covers the pipeline latency plus all taps
  constant c_WINDOW : positive := 4 * c_NBTAP + 8;

  type int_array_t is array (natural range <>) of integer;

  --! coefficients fir_generic_top is built with (c_COEFF in src/filter/fir_generic_top.vhdl)
  constant c_COEFFS : int_array_t(0 to c_NBTAP - 1) := (3, 18, -100, 1);

  signal clk    : std_logic                              := '0';
  signal datain : std_logic_vector(c_DSIZE - 1 downto 0) := (others => '0');
  signal firout : std_logic_vector(c_PSIZE - 1 downto 0);

  function sum (arr : int_array_t) return integer is
    variable v_ret : integer := 0;
  begin
    for i in arr'range loop
      v_ret := v_ret + arr(i);
    end loop;
    return v_ret;
  end function sum;

begin

  clk <= not clk after c_CLK_PERIOD / 2;

  fir_generic_top_inst : entity work.fir_generic_top(rtl)
    generic map (
      g_DATA_WIDTH => c_DSIZE,
      g_OUT_WIDTH  => c_PSIZE,
      g_NTAPS      => c_NBTAP
    )
    port map (
      clk         => clk,
      data_in     => datain,
      data_out    => firout,
      shifter_out => open
    );

  proc_main : process is

    variable v_resp : int_array_t(0 to c_WINDOW - 1);

    --! flush the pipeline with zeros
    procedure flush is
    begin
      datain <= (others => '0');
      for i in 0 to c_WINDOW - 1 loop
        wait until rising_edge(clk);
      end loop;
    end procedure flush;

    --! drive a one-cycle impulse of amplitude amp, record data_out for c_WINDOW cycles
    procedure drive_impulse (amp : integer) is
    begin
      wait until rising_edge(clk);
      datain <= std_logic_vector(to_signed(amp, c_DSIZE));
      wait until rising_edge(clk);
      datain <= (others => '0');
      for i in 0 to c_WINDOW - 1 loop
        wait until rising_edge(clk);
        v_resp(i) := to_integer(signed(firout));
        if v_resp(i) /= 0 then
          info("data_out = " & to_string(v_resp(i)) & " at " & to_string(i + 1) & " cycles after the impulse");
        end if;
      end loop;
    end procedure drive_impulse;

    --! check the non-zero samples of v_resp are amp * c_COEFFS, in order
    procedure check_taps (amp : integer) is
      variable v_first : integer := -1;
    begin
      for i in v_resp'range loop
        if v_resp(i) /= 0 then
          v_first := i;
          exit;
        end if;
      end loop;
      check(v_first >= 0, "impulse response has a non-zero sample");
      if v_first >= 0 then
        info("first non-zero output " & to_string(v_first + 1) & " cycles after the impulse");
        for i in 0 to c_NBTAP - 1 loop
          check(v_first + i <= v_resp'high, "tap " & to_string(i) & " inside the capture window");
          if v_first + i <= v_resp'high then
            check_equal(v_resp(v_first + i), amp * c_COEFFS(i), "tap " & to_string(i));
          end if;
        end loop;
        for i in v_first + c_NBTAP to v_resp'high loop
          check_equal(v_resp(i), 0, "output " & to_string(i) & " after the last tap");
        end loop;
      end if;
    end procedure check_taps;

  begin

    test_runner_setup(runner, RUNNER_CFG);

    while test_suite loop

      flush;

      if run("zero_input") then
        for i in 0 to c_WINDOW - 1 loop
          wait until rising_edge(clk);
          check_equal(to_integer(signed(firout)), 0, "output with zero input");
        end loop;

      elsif run("impulse_response") then
        drive_impulse(1);
        check_taps(1);

      elsif run("impulse_sum") then
        drive_impulse(1);
        check_equal(sum(v_resp), sum(c_COEFFS), "sum of the impulse response");

      elsif run("scaled_impulse") then
        drive_impulse(-7);
        check_taps(-7);
      end if;

    end loop;

    test_runner_cleanup(runner);

  end process proc_main;

  test_runner_watchdog(runner, 100 us);

end architecture sim;
