# Functional-verification evidence

The supplied archive contains NCLaunch functional-verification screenshots: `functionalverification.png`, `Postsyn FV.png`, `testbench.png`, `testbench_netlist.png` and `riscvtest.png`.

The testbench checks the expected write of decimal 25 to address 100 and flags the unexpected write at address 96. The instruction-memory program is transcribed into `Simulation/riscvtest.txt`. The reconstructed RTL has not yet been re-run in the original Cadence environment, so these screenshots document the original reported run rather than a new verification run.
