library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.Numeric_Std.all;

architecture Behavioral of RAM is
    -- Define memory array: 64 entries (2^6) of 18 bits each
    type ram_type is array (0 to 63) of std_logic_vector(17 downto 0);
    -- Initialize memory content to zero
    signal ram_block : ram_type := (others => (others => '0'));

begin
    process(Clk)
        variable idx1, idx2 : integer;
    begin
        if rising_edge(Clk) then
            -- Convert addresses to integers
            idx1 := to_integer(unsigned(addr1));
            idx2 := to_integer(unsigned(addr2));

            -- Default High Impedance state for outputs
            output1 <= (others => 'Z');
            output2 <= (others => 'Z');

            -- Case 1: Write Enable only
            if en_write = '1' and en_read1 = '0' and en_read2 = '0' then
                ram_block(idx1) <= input;

            -- Case 2: Read 1 only
            elsif en_write = '0' and en_read1 = '1' and en_read2 = '0' then
                output1(17 downto 0)  <= ram_block(idx1);
                -- Assumption from text: Last address is never used for read, so idx1+1 is safe
                output1(35 downto 18) <= ram_block(idx1 + 1);

            -- Case 3: Read 2 only
            elsif en_write = '0' and en_read1 = '0' and en_read2 = '1' then
                output2(17 downto 0)  <= ram_block(idx2);
                output2(35 downto 18) <= ram_block(idx2 + 1);

            -- Case 4: Read 1 and Read 2 simultaneously
            elsif en_write = '0' and en_read1 = '1' and en_read2 = '1' then
                output1(17 downto 0)  <= ram_block(idx1);
                output1(35 downto 18) <= ram_block(idx1 + 1);
                output2(17 downto 0)  <= ram_block(idx2);
                output2(35 downto 18) <= ram_block(idx2 + 1);

            -- Case 5: Write and Read 2 simultaneously
            -- Valid only if addr1 differs from addr2 AND addr1 differs from addr2 + 1
            elsif en_write = '1' and en_read1 = '0' and en_read2 = '1' then
                if (idx1 /= idx2) and (idx1 /= (idx2 + 1)) then
                    ram_block(idx1) <= input;
                    output2(17 downto 0)  <= ram_block(idx2);
                    output2(35 downto 18) <= ram_block(idx2 + 1);
                else
                    -- Conflict case: Do nothing, maintain Z outputs
                    null; 
                end if;

            -- All other cases (including en_write=1 and en_read1=1):
            -- Outputs remain Z, memory content does not change.
            else
                null;
            end if;
        end if;
    end process;

end Behavioral;