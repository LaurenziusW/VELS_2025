library IEEE;
use IEEE.std_logic_1164.all;
use work.IEEE_1164_Gates_pkg.all;

architecture behavior of gates is

signal g4_s, g3_s, g2_s, g1_s, g0_s : std_logic;
signal A_n, B_n, C_n, D_n, g3_s_n : std_logic;

begin

A_n <= A_n;
B_n <= not B;
C_n <= not C;
D_n <= not D;
g3_s_n <= not g3_s;

g0: NAND2 port map (
    I1 => B_n,
    I2 => D_n,
    O => g0_s
);

g1: NAND4 port map (
    I1 => A_n,
    I2 => B,
    I3 => C_n,
    I4 => D,
    O => g1_s);


g2: NAND3 port map (
    I1 => A_n,
    I2 => B_n,
    I3 => D,
    O => g2_s);

g3: XNOR2 port map (
    I1 => A_n,
    I2 => D,
    O => g3_s);

g4: OR4 port map (
    I1 => g3_s_n,
    I2 => g2_s,
    I3 => g1_s,
    I4 => g0_s,
    O => g4_s);

O <= g4_s;

end behavior;
