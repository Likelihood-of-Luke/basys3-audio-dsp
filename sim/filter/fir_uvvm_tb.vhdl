--==================================================================================================
--! @brief UVVM lesson testbench for fir_generic_top
--! @file fir_uvvm_tb.vhdl
--! @details
--! The same DUT as fir_tb.vhdl, written with the UVVM Utility Library and the UVVM scoreboard so it
--! can be read as a tutorial. Each numbered LESSON comment introduces one UVVM idea.
--!
--! VUnit still runs the testbench (runner_cfg, run("..."), test_runner_cleanup): VUnit finds and
--! launches the test cases, UVVM does the logging, checking and scoreboarding inside them. This is
--! the same split the other colibri testbenches use.
--==================================================================================================

library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;

library vunit_lib;
  context vunit_lib.vunit_context;

-- LESSON 1: UVVM is a set of VHDL libraries. uvvm_util is the base: logging (log), checks
-- (check_value, check_stable), waits (await_change, await_value) and alert counting. The context
-- pulls in all of it with one line.
library uvvm_util;
  context uvvm_util.uvvm_util_context;

-- LESSON 2: bitvis_vip_scoreboard is a UVVM "VIP" (verification IP). A scoreboard is a queue of
-- expected values: you push what the DUT should produce, then hand it what the DUT did produce,
-- and it compares, counts and reports.
library bitvis_vip_scoreboard;

-- SPDX-FileCopyrightText: 2026 CERN
--
-- SPDX-License-Identifier: CERN-OHL-W-2.0

entity fir_uvvm_tb is
  generic (
    RUNNER_CFG : string
  );
end entity fir_uvvm_tb;

architecture sim of fir_uvvm_tb is

  constant c_DSIZE      : natural := 16;
  constant c_PSIZE      : natural := 32;
  constant c_NBTAP      : natural := 4;
  constant c_CLK_PERIOD : time    := 50 ns;

  --! cycles to record after the impulse: covers the pipeline latency plus all taps
  constant c_WINDOW : positive := 4 * c_NBTAP + 8;

  type int_array_t is array (natural range <>) of integer;

  --! coefficients fir_generic_top is built with (c_COEFF in src/filter/fir_generic_top.vhdl)
  constant c_COEFFS : int_array_t(0 to c_NBTAP - 1) := (3, 18, -100, 1);

  signal clk    : std_logic                              := '0';
  signal datain : std_logic_vector(c_DSIZE - 1 downto 0) := (others => '0');
  signal firout : std_logic_vector(c_PSIZE - 1 downto 0);

  -- LESSON 3: the scoreboard is a generic package. You make your own copy for the type you want
  -- to compare (here: integer FIR samples), telling it how to compare two elements and how to
  -- print one in the log.
  package int_sb_pkg is new bitvis_vip_scoreboard.generic_sb_pkg
    generic map (
      T_ELEMENT         => integer,
      ELEMENT_MATCH     => "=",
      TO_STRING_ELEMENT => to_string
    );

  --! the scoreboard itself: a protected type, so it lives in a shared variable
  shared variable v_sb : int_sb_pkg.t_generic_sb;

begin

  -- LESSON 4: clock_generator replaces the hand-written "clk <= not clk after ...".
  clock_generator(clk, c_CLK_PERIOD);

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

    -- name used as the scope in UVVM log lines
    constant c_SCOPE : string := "FIR_TB";

    --! fill the pipeline with zeros
    procedure flush is
    begin
      datain <= (others => '0');
      wait_num_rising_edge(clk, c_WINDOW);
    end procedure flush;

  begin

    test_runner_setup(runner, RUNNER_CFG);

    -- LESSON 5: alerts. Every failed UVVM check raises an alert (NOTE, WARNING, ERROR, ...) and
    -- UVVM counts them. By default the first ERROR stops the simulation; a stop limit of 0 means
    -- "never stop", so one run shows every mismatch. The test still fails at the end (LESSON 10).
    set_alert_stop_limit(ERROR, 0);

    -- LESSON 6: log IDs. Each log line carries an ID; you can switch IDs on or off to control how
    -- chatty the transcript is. ID_LOG_HDR prints a banner, ID_SEQUENCER is for your own steps.
    -- ID_POS_ACK is the "check passed" message every successful check prints: turned off here so
    -- only failures stand out.
    disable_log_msg(ALL_MESSAGES);
    enable_log_msg(ID_LOG_HDR);
    enable_log_msg(ID_SEQUENCER);
    enable_log_msg(ID_SEQUENCER_SUB);

    while test_suite loop

      flush;

      if run("zero_input") then
        log(ID_LOG_HDR, "Zero input gives zero output", c_SCOPE);

        -- LESSON 7: check_value compares now and raises an alert if different.
        -- check_stable looks backwards: has the signal stayed unchanged for the last N ns? So run
        -- the clock first, then ask.
        wait_num_rising_edge(clk, c_WINDOW);
        check_value(firout, std_logic_vector(to_signed(0, c_PSIZE)), ERROR, "data_out is zero", c_SCOPE);
        check_stable(firout, c_WINDOW * c_CLK_PERIOD, ERROR, "data_out stayed zero", c_SCOPE);

      elsif run("impulse_scoreboard") then
        log(ID_LOG_HDR, "Impulse response through a scoreboard", c_SCOPE);

        -- LESSON 8: load the scoreboard with what the DUT should produce, in order.
        v_sb.set_scope(c_SCOPE);
        v_sb.enable(VOID);
        for i in c_COEFFS'range loop
          v_sb.add_expected(c_COEFFS(i));
        end loop;

        -- drive a one-cycle impulse of 1
        wait until rising_edge(clk);
        datain <= std_logic_vector(to_signed(1, c_DSIZE));
        wait until rising_edge(clk);
        datain <= (others => '0');
        log(ID_SEQUENCER, "impulse sent", c_SCOPE);

        -- LESSON 9: await_change waits for a signal to change, with a timeout: if nothing happens
        -- between min and max time it raises an alert instead of hanging the simulation.
        await_change(firout, 0 ns, c_WINDOW * c_CLK_PERIOD, ERROR, "first output sample", c_SCOPE);

        -- every non-zero output sample goes to the scoreboard, which compares it with the next
        -- expected value. data_out is registered, so sample it on the falling edge, half a
        -- cycle after it changed, never on the rising edge where it is being updated.
        for i in 0 to c_WINDOW - 1 loop
          wait until falling_edge(clk);
          if to_integer(signed(firout)) /= 0 then
            log(ID_SEQUENCER_SUB, "data_out = " & to_string(to_integer(signed(firout))), c_SCOPE);
            if v_sb.is_empty(VOID) then
              -- LESSON 9b: alert() raises an alert of your own, counted like any failed check
              alert(ERROR, "unexpected extra sample " & to_string(to_integer(signed(firout))), c_SCOPE);
            else
              v_sb.check_received(to_integer(signed(firout)));
            end if;
          end if;
        end loop;

        -- anything still queued was never produced by the DUT
        check_value(v_sb.is_empty(VOID), ERROR, "every expected sample was received", c_SCOPE);
        v_sb.report_counters(VOID);
      end if;

    end loop;

    -- LESSON 10: the final summary lists every alert raised. VUnit only knows a test failed if it
    -- is told, so the error count is handed to a VUnit check.
    report_alert_counters(FINAL);
    check_equal(get_alert_counter(ERROR), 0, "UVVM errors in this test");

    test_runner_cleanup(runner);

  end process proc_main;

  test_runner_watchdog(runner, 100 us);

end architecture sim;
