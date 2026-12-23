--! @title Sample framer
--! @file sample_framer.vhdl
--!
--! Splits 16-bit samples into the 3-byte wire format used by
--! sample_deframer (see that file for the format) and hands the bytes to
--! uart_tx with a valid/ready handshake.
--!
--! The sample input is a valid/ready stream (intended to be fed from a
--! first-word-fall-through FIFO: sample_vld_i = not empty, sample_rdy_o = rdreq).

library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;

entity sample_framer is
  port (
    clk_i        : in    std_logic;
    reset_i      : in    std_logic;
    --! sample stream in
    sample_i     : in    std_logic_vector(15 downto 0);
    sample_vld_i : in    std_logic;
    sample_rdy_o : out   std_logic;
    --! byte stream out (to uart_tx)
    byte_o       : out   std_logic_vector(7 downto 0);
    byte_vld_o   : out   std_logic;
    byte_rdy_i   : in    std_logic
  );
end entity sample_framer;

architecture rtl of sample_framer is

  type state_t is (S_IDLE, S_HEAD, S_MID, S_LOW);

  signal state : state_t := S_IDLE;
  signal smp   : std_logic_vector(15 downto 0) := (others => '0');

begin

  sample_rdy_o <= '1' when state = S_IDLE else
                  '0';

  with state select byte_o <=
    "100000" & smp(15 downto 14) when S_HEAD,
    '0' & smp(13 downto 7)       when S_MID,
    '0' & smp(6 downto 0)        when S_LOW,
    (others => '0')              when others;

  byte_vld_o <= '0' when state = S_IDLE else
                '1';

  proc_frame : process (clk_i) is
  begin

    if rising_edge(clk_i) then
      if (reset_i = '1') then
        state <= S_IDLE;
      else

        case state is

          when S_IDLE =>
            if (sample_vld_i = '1') then
              smp   <= sample_i;
              state <= S_HEAD;
            end if;

          when S_HEAD =>
            if (byte_rdy_i = '1') then
              state <= S_MID;
            end if;

          when S_MID =>
            if (byte_rdy_i = '1') then
              state <= S_LOW;
            end if;

          when S_LOW =>
            if (byte_rdy_i = '1') then
              state <= S_IDLE;
            end if;

        end case;

      end if;
    end if;

  end process proc_frame;

end architecture rtl;
