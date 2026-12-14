# Functional verification

The processor was functionally verified in Cadence NCLaunch using the supplied Verilog testbench.

The testbench checks the data-memory write operation. The expected result is decimal **25** written to address **100**. A write to address **96** is treated as an unexpected result.

## Verification screenshots

![Functional verification](functionalverification.png)

![Post-synthesis functional verification](Postsyn%20FV.png)

![Testbench](testbench.png)

![Testbench netlist](testbench_netlist.png)

![Instruction test program](riscvtest.png)

The editable testbench is in [TB/testbench.v](../TB/testbench.v), and the instruction-memory program is in [Simulation/riscvtest.txt](../Simulation/riscvtest.txt).
