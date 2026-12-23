--! @title Sample deframer
--! @file sample_deframer.vhdl
--!
--! Reassembles 16-bit audio samples from the UART byte stream.
--!
--! Wire format (3 bytes per sample, MSB of each byte marks the frame start):
--!   byte 0 : 1 0 0 0 0 0 s15 s14
--!   byte 1 : 0 s13 .. s7
--!   byte 2 : 0 s6  .. s0
--!
--! A byte with bit 7 set always starts a new frame, so after a lost or
--! corrupted byte the deframer drops at most one sample and resyncs on the
--! next header byte. Bits 6..2 of byte 0 are reserved (send zero); they can
--! later carry a channel id or command bits.
--!
--! sync_err_o pulses for one cycle whenever a byte arrives that does not fit
--! the expected position in the frame.

library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;

entity sample_deframer is
  port (
    clk_i        : in    std_logic;
    reset_i      : in    std_logic;
    --! byte stream from uart_rx (no backpressure)
    byte_i       : in    std_logic_vector(7 downto 0);
    byte_vld_i   : in    std_logic;
    --! reassembled samples, one-cycle valid strobe
    sample_o     : out   std_logic_vector(15 downto 0);
    sample_vld_o : out   std_logic;
    sync_err_o   : out   std_logic
  );
end entity sample_deframer;

architecture rtl of sample_deframer is

  type state_t is (S_HEAD, S_MID, S_LOW);

  signal state    : state_t                       := S_HEAD;
  signal acc      : std_logic_vector(15 downto 0) := (others => '0');
  signal vld      : std_logic                     := '0';
  signal sync_err : std_logic                     := '0';

begin

  proc_deframe : process (clk_i) is
  begin

    if rising_edge(clk_i) then
      vld      <= '0';
      sync_err <= '0';

      if (reset_i = '1') then
        state <= S_HEAD;
      elsif (byte_vld_i = '1') then
        if (byte_i(7) = '1') then
          -- header byte: always (re)starts a frame
          acc(15 downto 14) <= byte_i(1 downto 0);
          state             <= S_MID;
          if (state /= S_HEAD) then
            sync_err <= '1';
          end if;
        else

          case state is

            when S_HEAD =>
              -- continuation byte without a header: discard
              sync_err <= '1';

            when S_MID =>
              acc(13 downto 7) <= byte_i(6 downto 0);
              state            <= S_LOW;

            when S_LOW =>
              acc(6 downto 0) <= byte_i(6 downto 0);
              vld             <= '1';
              state           <= S_HEAD;

          end case;

        end if;
      end if;
    end if;

  end process proc_deframe;

  sample_o     <= acc;
  sample_vld_o <= vld;
  sync_err_o   <= sync_err;

end architecture rtl;
