library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

architecture behavior of counter is

    -- Internes Signal für den Zählerstand.
    -- Wir verwenden den Typ 'unsigned' aus numeric_std für arithmetische Operationen (Inkrementieren).
    signal s_count : unsigned(7 downto 0);

begin

    -- Dies ist der Hauptprozess, der die gesamte Logik des Zählers steuert.
    -- Er reagiert auf die Taktflanke (CLK) und den asynchronen Reset (AsyncClear).
    process (CLK, AsyncClear)
    begin
    
        -- 1. Asynchroner Clear (höchste Priorität)
        -- Wenn AsyncClear '1' ist, wird der Zähler sofort auf 0 gesetzt,
        -- unabhängig vom Takt oder anderen Signalen.
        if AsyncClear = '1' then
            s_count <= (others => '0'); -- Setzt alle 8 Bits auf '00000000'

        -- 2. Synchroner Teil (reagiert auf die steigende Taktflanke)
        elsif rising_edge(CLK) then
        
            -- 3. Globales Enable
            -- Die gesamte synchrone Logik ist nur aktiv, wenn Enable '1' ist.
            -- Wenn Enable '0' ist, behält s_count seinen Wert (Hold-Bedingung).
            if Enable = '1' then
            
                -- 4. Synchroner Reset (Priorität 1 innerhalb der Taktflanke)
                if RST = '1' then
                    s_count <= (others => '0'); -- Setzt auf "00000000"
                    
                -- 5. Synchrones Laden (Priorität 2)
                elsif SyncLoadInput = '1' then
                    -- Lädt den Wert vom Input-Port.
                    -- Der std_logic_vector 'Input' muss in 'unsigned' umgewandelt werden.
                    s_count <= unsigned(Input);
                    
                -- 6. Inkrementieren (Standardaktion, Priorität 3)
                else
                    s_count <= s_count + 1;
                    
                end if;
            end if;
        end if;
    end process;

    -- 7. Ausgangszuweisung
    -- Das interne 'unsigned' Signal s_count wird (jederzeit)
    -- dem 'std_logic_vector' Output-Port zugewiesen.
    Output <= std_logic_vector(s_count);

end behavior;