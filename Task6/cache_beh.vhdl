library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

architecture behavior of cache is

    type cache_entry is record
        tag  : std_logic_vector(4 downto 0);
        data : std_logic_vector(3 downto 0);
    end record;

    type cache_memory is array (0 to 29) of cache_entry;

    -- Constant cache content derived from Table 1
    constant CACHE_CONTENT : cache_memory := (
        0  => ("01011", "1101"),
        1  => ("10001", "0010"),
        2  => ("11100", "1100"),
        3  => ("11101", "1111"),
        4  => ("10011", "1010"),
        5  => ("10100", "1111"),
        6  => ("11010", "1000"),
        7  => ("11011", "1000"),
        8  => ("10110", "1001"),
        9  => ("11111", "1001"),
        10 => ("00011", "1101"),
        11 => ("10001", "1110"),
        12 => ("10010", "0010"),
        13 => ("11111", "1101"),
        14 => ("10110", "1010"),
        15 => ("11101", "1011"),
        16 => ("10110", "1110"),
        17 => ("01111", "0101"),
        18 => ("11111", "1110"),
        19 => ("11011", "1011"),
        20 => ("00100", "1100"),
        21 => ("00011", "1101"),
        22 => ("10101", "1110"),
        23 => ("11101", "1000"),
        24 => ("10111", "1110"),
        25 => ("10011", "0101"),
        26 => ("01010", "1100"),
        27 => ("11000", "1011"),
        28 => ("10000", "1110"),
        29 => ("11111", "1111")
    );

begin

    process(clk)
        variable index_int : integer;
        variable tag_bits  : std_logic_vector(4 downto 0);
    begin
        if falling_edge(clk) then
            -- Default outputs
            data  <= (others => 'Z');
            ch_cm <= '0';

            if en_read = '1' then
                -- Calculate Index (lower 5 bits) and Tag (upper 5 bits)
                -- N = |log2(30)| = 5 bits for index.
                index_int := to_integer(unsigned(addr(4 downto 0)));
                tag_bits  := addr(9 downto 5);

                -- Check if index is within valid range (0-29)
                if index_int <= 29 then
                    -- Compare stored tag with address tag
                    if CACHE_CONTENT(index_int).tag = tag_bits then
                        -- Cache Hit
                        data  <= CACHE_CONTENT(index_int).data;
                        ch_cm <= '1';
                    else
                        -- Cache Miss
                        data  <= (others => 'Z');
                        ch_cm <= '0';
                    end if;
                else
                    -- Index out of range
                    data  <= (others => 'Z');
                    ch_cm <= '0';
                end if;
            end if;
        end if;
    end process;

end behavior;