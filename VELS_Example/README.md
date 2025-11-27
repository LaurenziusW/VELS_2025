# VELS Example
be aware of the correct order!  
ghdl compiles from left to right  

## Typical Compile Order

1) gate entities 
2) architectures for the gate entities
3) Package (must be done after 1, because otherwise component is not known)
4) your entity
5) your architecture (needs to know all above)

This example is related to the first VELS taks using packages (if there is no package, skip step 1-3)

## GHDL commands
1) `ghdl -a IEEE_1164_Gates.vhdl IEEE_1164_Gates_beh.vhdl IEEE_1164_Gates_pkg.vhdl gates.vhdl gates_beh.vhdl testbench.vhdl`
2) `ghdl -r testbench --vcd=wave_file.vcd`
3) `gtkwave wave_file.vcd`