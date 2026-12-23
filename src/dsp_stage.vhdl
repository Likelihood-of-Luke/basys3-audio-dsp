--! @title DSP stage (feed-through placeholder)
--! @file dsp_stage.vhdl
--!
--! Clock-agnostic, sample-in / sample-out processing slot.
--!
--! Contract for anything that replaces this architecture:
--!   * All state advances only on s_vld_i = '1'. The fabric clock (100 MHz)
--!     has no relation to the audio sample rate; samples may arrive every
--!     cycle (simulation) or every ~2000 cycles (48 kHz over UART).
--!   * Every input sample produces exactly one output sample, m_vld_o is a
--!     one-cycle strobe, and the latency is fixed (here: 1 cycle).
--!   * There is no backpressure: the DSP must be ready for the next sample
--!     before it arrives. Over the 2 Mbaud UART link samples are at least
--!     3 bytes * 10 bits * 50 clk = 1500 cycles apart, so multi-cycle
--!     (e.g. time-multiplexed MAC) architectures are fine.
--!
--! Currently a registered feed-through.

library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;

entity dsp_stage is
  generic (
    g_DATA_WIDTH : positive := 16
  );
  port (
    clk_i    : in    std_logic;
    reset_i  : in    std_logic;
    --! input samples (signed two's complement)
    s_data_i : in    std_logic_vector(g_DATA_WIDTH - 1 downto 0);
    s_vld_i  : in    std_logic;
    --! output samples (signed two's complement)
    m_data_o : out   std_logic_vector(g_DATA_WIDTH - 1 downto 0);
    m_vld_o  : out   std_logic
  );
end entity dsp_stage;

architecture feedthrough of dsp_stage is

begin

  proc_reg : process (clk_i) is
  begin

    if rising_edge(clk_i) then
      if (reset_i = '1') then
        m_vld_o <= '0';
      else
        m_vld_o <= s_vld_i;
      end if;
      if (s_vld_i = '1') then
        m_data_o <= s_data_i;
      end if;
    end if;

  end process proc_reg;

end architecture feedthrough;
