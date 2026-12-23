--! @title Testbench for basys3_audio_top
--!
--! Drives the RsRx pin with a 2 Mbaud UART byte stream (back-to-back bytes,
--! as the FT2232 delivers USB bursts), decodes RsTx, and checks that the
--! feed-through returns every sample unchanged and in order.

library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;
  use ieee.math_real.all;

library vunit_lib;
  context vunit_lib.vunit_context;

library osvvm;
  use osvvm.randompkg.all;

entity tb_basys3_audio_top is
  generic (
    RUNNER_CFG : string
  );
end entity tb_basys3_audio_top;

architecture sim of tb_basys3_audio_top is

  constant c_CLK_PERIOD : time     := 10 ns;
  constant c_BAUD_RATE  : positive := 2_000_000;
  constant c_BIT        : time     := 1 sec / c_BAUD_RATE;
  constant c_MAX_SMP    : positive := 4096;

  type smp_array_t is array (natural range <>) of std_logic_vector(15 downto 0);

  signal clk  : std_logic := '0';
  signal btnc : std_logic := '0';
  signal rsrx : std_logic := '1';
  signal rstx : std_logic;
  signal led  : std_logic_vector(15 downto 0);

  -- samples decoded from RsTx
  signal rx_smp   : smp_array_t(0 to c_MAX_SMP - 1);
  signal rx_count : natural := 0;
  signal rx_flush : boolean := false;

  procedure uart_send (
    signal pin : out std_logic;
    byte       : std_logic_vector(7 downto 0)
  ) is
  begin

    pin <= '0';
    wait for c_BIT;

    for i in 0 to 7 loop
      pin <= byte(i);
      wait for c_BIT;
    end loop;

    pin <= '1';
    wait for c_BIT;

  end procedure uart_send;

  procedure send_sample (
    signal pin : out std_logic;
    smp        : std_logic_vector(15 downto 0)
  ) is
  begin

    uart_send(pin, "100000" & smp(15 downto 14));
    uart_send(pin, '0' & smp(13 downto 7));
    uart_send(pin, '0' & smp(6 downto 0));

  end procedure send_sample;

begin

  clk <= not clk after c_CLK_PERIOD / 2;

  dut : entity work.basys3_audio_top
    generic map (
      g_CLK_PERIOD => c_CLK_PERIOD,
      g_BAUD_RATE  => c_BAUD_RATE,
      g_FIFO_DEPTH => 1024,
      g_LED_HOLD   => 100,
      g_DEBOUNCE   => 4
    )
    port map (
      clk  => clk,
      btnc => btnc,
      rsrx => rsrx,
      rstx => rstx,
      led  => led
    );

  ------------------------------------------------------------------------------
  -- RsTx monitor: UART decode + sample deframing
  ------------------------------------------------------------------------------
  proc_monitor : process is

    variable v_byte  : std_logic_vector(7 downto 0);
    variable v_acc   : std_logic_vector(15 downto 0);
    variable v_pos   : natural := 0;
    variable v_count : natural := 0;

  begin

    wait until falling_edge(rstx) or rx_flush;

    if (rx_flush) then
      v_count  := 0;
      v_pos    := 0;
      rx_count <= 0;
      wait until not rx_flush;
    else
      wait for c_BIT * 1.5;

      for i in 0 to 7 loop
        v_byte(i) := rstx;
        wait for c_BIT;
      end loop;

      check_equal(rstx, '1', "stop bit");

      if (v_byte(7) = '1') then
        check_equal(v_pos, 0, "header byte only expected at frame start");
        check_equal(v_byte(6 downto 2), std_logic_vector'("00000"), "reserved bits");
        v_acc(15 downto 14) := v_byte(1 downto 0);
        v_pos               := 1;
      elsif (v_pos = 1) then
        v_acc(13 downto 7) := v_byte(6 downto 0);
        v_pos              := 2;
      elsif (v_pos = 2) then
        v_acc(6 downto 0) := v_byte(6 downto 0);
        v_pos             := 0;
        rx_smp(v_count)   <= v_acc;
        v_count           := v_count + 1;
        rx_count          <= v_count;
      else
        check_failed("continuation byte without header on RsTx");
      end if;
    end if;

  end process proc_monitor;

  ------------------------------------------------------------------------------
  -- Stimulus
  ------------------------------------------------------------------------------
  proc_main : process is

    variable v_rnd  : randomptype;
    variable v_sent : smp_array_t(0 to c_MAX_SMP - 1);
    variable v_n    : natural;

    procedure reset_dut is
    begin

      rx_flush <= true;
      btnc     <= '1';
      wait for 1 us;
      btnc     <= '0';
      wait for 1 us;
      rx_flush <= false;
      wait for 1 us;

    end procedure reset_dut;

    procedure wait_and_check (
      n : natural
    ) is
    begin

      -- worst case: n samples * 3 bytes * 11 bit times, plus slack
      if (rx_count < n) then
        wait until rx_count = n for n * 3 * 11 * c_BIT + 100 us;
      end if;

      check_equal(rx_count, n, "number of samples returned");

      for i in 0 to n - 1 loop
        check_equal(rx_smp(i), v_sent(i), "sample " & integer'image(i));
      end loop;

      -- nothing extra arrives
      wait for 20 * c_BIT;
      check_equal(rx_count, n, "no extra samples");
      check_equal(led(4), '0', "no fifo overflow");

    end procedure wait_and_check;

  begin

    test_runner_setup(runner, RUNNER_CFG);
    v_rnd.InitSeed(v_rnd'instance_name);

    while test_suite loop

      reset_dut;

      if run("corner_values") then
        v_sent(0 to 5) := (x"0000", x"ffff", x"7fff", x"8000", x"5555", x"aaaa");
        v_n            := 6;

        for i in 0 to v_n - 1 loop
          send_sample(rsrx, v_sent(i));
        end loop;

        wait_and_check(v_n);
        check_equal(led(3), '0', "no sync error");
      elsif run("random_burst") then
        -- 2000 back-to-back samples: input arrives at 10 bits/byte, output
        -- drains at 11 bits/byte, so the fifo must absorb the difference
        v_n := 2000;

        for i in 0 to v_n - 1 loop
          v_sent(i) := v_rnd.RandSlv(16);
          send_sample(rsrx, v_sent(i));
        end loop;

        wait_and_check(v_n);
        check_equal(led(3), '0', "no sync error");
      elsif run("resync_after_bad_bytes") then
        v_sent(0) := x"1234";
        send_sample(rsrx, v_sent(0));
        -- stray continuation byte: must be dropped
        uart_send(rsrx, x"2A");
        v_sent(1) := x"cafe";
        send_sample(rsrx, v_sent(1));
        -- truncated frame (header + 1 byte) followed by a good frame
        uart_send(rsrx, x"81");
        uart_send(rsrx, x"11");
        v_sent(2) := x"8001";
        send_sample(rsrx, v_sent(2));

        wait_and_check(3);
        check_equal(led(3), '1', "sync error flagged");

        -- sticky flag clears on reset
        reset_dut;
        check_equal(led(3), '0', "sync error cleared by reset");
      elsif run("sparse_samples") then
        -- 48 kHz pacing with idle gaps, as from a real audio callback
        v_n := 32;

        for i in 0 to v_n - 1 loop
          v_sent(i) := v_rnd.RandSlv(16);
          send_sample(rsrx, v_sent(i));
          wait for 1 sec / 48_000 - 30 * c_BIT;
        end loop;

        wait_and_check(v_n);
      end if;

    end loop;

    test_runner_cleanup(runner);

  end process proc_main;

  test_runner_watchdog(runner, 50 ms);

end architecture sim;
