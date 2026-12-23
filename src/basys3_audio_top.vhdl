--! @title Basys3 UART audio DSP top
--! @file basys3_audio_top.vhdl
--!
--! Laptop <-> Basys3 audio streaming over the on-board FT2232 USB-UART.
--!
--!   RsRx -> uart_rx -> sample_deframer -> dsp_stage -> fifo -> sample_framer -> uart_tx -> RsTx
--!
--! The FPGA has no notion of the audio sample rate: the laptop's audio clock
--! paces everything and each received sample produces exactly one sample
--! back. The FIFO only absorbs USB burst arrivals (FTDI delivers bytes
--! back-to-back at 10 bits/byte, colibri uart_tx sends at 11 bits/byte).
--!
--! LEDs:
--!   LD0  heartbeat
--!   LD1  RX activity
--!   LD2  TX activity
--!   LD3  framing/sync error seen (sticky, clear with BTNC)
--!   LD4  output FIFO overflow seen (sticky, clear with BTNC)
--!   LD15..LD8  output FIFO fill level (bar graph)

library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;

library colibri;
  use colibri.utils.all;

entity basys3_audio_top is
  generic (
    g_CLK_PERIOD : time     := 10 ns;
    g_BAUD_RATE  : positive := 2_000_000;
    --! output sample FIFO depth (power of two)
    g_FIFO_DEPTH : positive := 1024;
    --! LED activity stretch in clock cycles (~20 ms at 100 MHz)
    g_LED_HOLD   : positive := 2_000_000;
    --! reset button debounce time in clock cycles (~1 ms at 100 MHz)
    g_DEBOUNCE   : positive := 100_000
  );
  -- Port names follow the Digilent Basys-3 master XDC (constr/basys3_audio.xdc),
  -- so the colibri port case/suffix rules are waived for this port list only.
  -- vsg_off port_010 port_025 port_605 port_606
  port (
    clk  : in    std_logic; --! 100 MHz board oscillator
    btnC : in    std_logic; --! reset button
    RsRx : in    std_logic; --! UART: laptop -> FPGA
    RsTx : out   std_logic; --! UART: FPGA -> laptop
    led  : out   std_logic_vector(15 downto 0)
  );
-- vsg_on
end entity basys3_audio_top;

architecture rtl of basys3_audio_top is

  constant c_WIDTH : positive := 16;

  signal btn_sync : std_logic_vector(0 downto 0);
  signal btn_db   : std_logic_vector(0 downto 0);
  signal rst      : std_logic;

  -- uart byte streams
  signal rx_byte : std_logic_vector(7 downto 0);
  signal rx_vld  : std_logic;
  signal tx_byte : std_logic_vector(7 downto 0);
  signal tx_vld  : std_logic;
  signal tx_rdy  : std_logic;

  -- sample streams
  signal in_smp   : std_logic_vector(c_WIDTH - 1 downto 0);
  signal in_vld   : std_logic;
  signal out_smp  : std_logic_vector(c_WIDTH - 1 downto 0);
  signal out_vld  : std_logic;
  signal sync_err : std_logic;

  -- output fifo
  signal fifo_q     : std_logic_vector(c_WIDTH - 1 downto 0);
  signal fifo_empty : std_logic;
  signal fifo_full  : std_logic;
  signal fifo_rd    : std_logic;
  signal fifo_used  : unsigned(log2ceil(g_FIFO_DEPTH) downto 0);

  -- status
  signal err_sticky : std_logic                    := '0';
  signal ovf_sticky : std_logic                    := '0';
  signal act_pulse  : std_logic_vector(1 downto 0); -- 0: rx byte, 1: tx byte
  signal act_led    : std_logic_vector(1 downto 0) := (others => '0');
  signal heartbeat  : std_logic;
  signal level_bar  : std_logic_vector(7 downto 0);

begin

  ------------------------------------------------------------------------------
  -- Reset: synchronise + debounce button, assert at power-up (all colibri)
  ------------------------------------------------------------------------------
  btn_synchro_inst : entity colibri.synchro
    generic map (
      g_DATA_LENGTH => 1
    )
    port map (
      clk_i   => clk,
      reset_i => '0',
      data_i  => (0 => btnC),
      data_o  => btn_sync
    );

  btn_debouncer_inst : entity colibri.debouncer
    generic map (
      g_WIDTH          => 1,
      g_RESET_VAL      => "0",
      g_CLOCK_PERIOD   => g_CLK_PERIOD,
      g_DEBOUNCE_RATIO => g_DEBOUNCE
    )
    port map (
      clk_i   => clk,
      reset_i => '0',
      data_i  => btn_sync,
      data_o  => btn_db
    );

  powerup_reset_inst : entity colibri.powerup_reset
    generic map (
      g_POLARITY => '1',
      g_DURATION => 16
    )
    port map (
      clk_i       => clk,
      reset_ext_i => btn_db(0),
      reset_o     => rst
    );

  ------------------------------------------------------------------------------
  -- UART (colibri)
  ------------------------------------------------------------------------------
  uart_inst : entity colibri.uart
    generic map (
      g_CLOCK_PERIOD => g_CLK_PERIOD,
      g_BAUD_RATE    => g_BAUD_RATE
    )
    port map (
      clk_i      => clk,
      reset_i    => rst,
      tx_data_i  => tx_byte,
      tx_valid_i => tx_vld,
      tx_ready_o => tx_rdy,
      rx_data_o  => rx_byte,
      rx_valid_o => rx_vld,
      rx_pin_i   => RsRx,
      tx_pin_o   => RsTx
    );

  ------------------------------------------------------------------------------
  -- Bytes -> samples
  ------------------------------------------------------------------------------
  deframer_inst : entity work.sample_deframer
    port map (
      clk_i        => clk,
      reset_i      => rst,
      byte_i       => rx_byte,
      byte_vld_i   => rx_vld,
      sample_o     => in_smp,
      sample_vld_o => in_vld,
      sync_err_o   => sync_err
    );

  ------------------------------------------------------------------------------
  -- DSP slot (feed-through for now)
  ------------------------------------------------------------------------------
  dsp_inst : entity work.dsp_stage
    generic map (
      g_DATA_WIDTH => c_WIDTH
    )
    port map (
      clk_i    => clk,
      reset_i  => rst,
      s_data_i => in_smp,
      s_vld_i  => in_vld,
      m_data_o => out_smp,
      m_vld_o  => out_vld
    );

  ------------------------------------------------------------------------------
  -- Output FIFO (colibri, first-word fall-through)
  ------------------------------------------------------------------------------
  fifo_inst : entity colibri.fifo
    generic map (
      g_NUM_WORDS   => g_FIFO_DEPTH,
      g_INPUT_WIDTH => c_WIDTH,
      g_ENABLE_FWFT => true
    )
    port map (
      clk_i   => clk,
      reset_i => rst,
      data_i  => out_smp,
      wrreq_i => out_vld,
      rdreq_i => fifo_rd,
      q_o     => fifo_q,
      usedw_o => fifo_used,
      empty_o => fifo_empty,
      full_o  => fifo_full
    );

  ------------------------------------------------------------------------------
  -- Samples -> bytes
  ------------------------------------------------------------------------------
  framer_inst : entity work.sample_framer
    port map (
      clk_i        => clk,
      reset_i      => rst,
      sample_i     => fifo_q,
      sample_vld_i => not fifo_empty,
      sample_rdy_o => fifo_rd,
      byte_o       => tx_byte,
      byte_vld_o   => tx_vld,
      byte_rdy_i   => tx_rdy
    );

  ------------------------------------------------------------------------------
  -- Status LEDs
  ------------------------------------------------------------------------------
  heartbeat_inst : entity colibri.heartbeat
    generic map (
      g_BEAT_PERIOD => 1 sec,
      g_CLK_PERIOD  => g_CLK_PERIOD
    )
    port map (
      clk_i       => clk,
      reset_i     => rst,
      heartbeat_o => heartbeat
    );

  -- activity LEDs: retriggerable pulse stretchers built on colibri.counter
  act_pulse(0) <= rx_vld;
  act_pulse(1) <= tx_vld and tx_rdy;

  gen_activity : for i in act_pulse'range generate
    signal expired : std_logic;
  begin

    hold_counter_inst : entity colibri.counter
      generic map (
        g_MODULO => g_LED_HOLD
      )
      port map (
        clk_i        => clk,
        reset_i      => rst or act_pulse(i),
        enable_i     => act_led(i),
        wraparound_o => expired
      );

    proc_act : process (clk) is
    begin

      if rising_edge(clk) then
        if (rst = '1') then
          act_led(i) <= '0';
        elsif (act_pulse(i) = '1') then
          act_led(i) <= '1';
        elsif (expired = '1') then
          act_led(i) <= '0';
        end if;
      end if;

    end process proc_act;

  end generate gen_activity;

  proc_status : process (clk) is
  begin

    if rising_edge(clk) then
      if (rst = '1') then
        err_sticky <= '0';
        ovf_sticky <= '0';
      else
        if (sync_err = '1') then
          err_sticky <= '1';
        end if;
        if (out_vld = '1' and fifo_full = '1') then
          ovf_sticky <= '1';
        end if;
      end if;

      -- thermometer-coded fill level: one LED per 1/8 of the FIFO
      for i in 0 to 7 loop
        if (fifo_used > to_unsigned(i * g_FIFO_DEPTH / 8, fifo_used'length)) then
          level_bar(i) <= '1';
        else
          level_bar(i) <= '0';
        end if;
      end loop;

    end if;

  end process proc_status;

  led(0)           <= heartbeat;
  led(1)           <= act_led(0);
  led(2)           <= act_led(1);
  led(3)           <= err_sticky;
  led(4)           <= ovf_sticky;
  led(7 downto 5)  <= (others => '0');
  led(15 downto 8) <= level_bar;

end architecture rtl;
