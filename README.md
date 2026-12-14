# 32-bit Single-Cycle RISC-V Processor — RTL-to-GDSII

This project implements a 32-bit, single-cycle RISC-V processor in Verilog HDL and documents its implementation from RTL simulation through synthesis and physical design.

The design was developed and verified using Cadence NCLaunch, Genus and Innovus in a 90 nm GPDK technology environment.

## Processor architecture

The processor is built from a controller and datapath. Its main blocks include the program counter, instruction decoder, register file, immediate-generation unit, ALU, adders and multiplexers. The top-level module connects the processor to instruction and data memory models.

The Verilog source is in [RTL/](RTL/), and the simulation testbench is in [TB/testbench.v](TB/testbench.v). The instruction-memory program is provided in [Simulation/riscvtest.txt](Simulation/riscvtest.txt).

| RTL file | Description |
|---|---|
| `top.v` | Top-level processor and memory connections |
| `riscvsingle.v` | Single-cycle processor core |
| `datapath.v` | Program-counter, register-file, ALU and write-back datapath |
| `controller.v` | Control-signal generation |
| `maindec.v`, `aludec.v` | Main and ALU instruction decoders |
| `alu.v` | Arithmetic and logic operations |
| `regfile.v` | Register file |
| `extend.v` | Immediate generation |
| `adder.v`, `mux2.v`, `mux3.v` | Datapath arithmetic and selection blocks |
| `flopr.v`, `flopenr.v` | Sequential elements |
| `imem.v`, `dmem.v` | Instruction and data memory models |

## Implemented instruction subset

The RTL currently implements this subset of the RISC-V base integer instructions:

| Instruction group | Implemented operations |
|---|---|
| Register-register | ADD, SUB, AND, OR, SLT |
| Immediate arithmetic/logic | ADDI, ANDI, ORI, SLTI |
| Load/store | LW, SW |
| Branch | BEQ |
| Jump | JAL |

This is a teaching-oriented subset, not a complete RV32I implementation. Instructions such as BNE, BLT, BGE, JALR, shifts, unsigned comparisons, byte/halfword memory accesses and the U-type instructions are not implemented in the current decoder/ALU.

## Functional verification

Functional verification was carried out in Cadence NCLaunch using the project testbench. The test checks the processor's data-memory write behaviour: the expected result is decimal **25** written to address **100**, with an unexpected write to address **96** flagged as an error.

The testbench and instruction-memory program are included as editable source files. Screenshots of the verification run are in [FV_Results/](FV_Results/).

## Synthesis and physical design

Logic synthesis was performed in Cadence Genus. The resulting netlist was taken into Cadence Innovus for floorplanning, power planning, standard-cell placement, clock-tree synthesis, routing and final layout generation.

The final layout produced by the implementation flow is shown below. The remaining screenshots are organised by stage:

![Final processor layout](Physical_Design/Final_Layout/fiinal%20chip.png)
- [Synthesis](Synthesis/README.md)
- [Floorplanning](Physical_Design/Floorplanning/)
- [Power planning](Physical_Design/Power_Planning/)
- [Placement](Physical_Design/Placement/)
- [Clock-tree synthesis](Physical_Design/Clock_Tree_Synthesis/)
- [Routing](Physical_Design/Routing/)
- [Final layout and GDS](Physical_Design/Final_Layout/)
- [Timing analysis](Timing_Analysis/README.md)

## Reported implementation results

The following values are recorded in the project reports and Cadence result screenshots.

| Metric | Result |
|---|---:|
| Technology | 90 nm GPDK |
| Clock period / target frequency | 10 ns / 100 MHz |
| Genus mapped cell count | 3,388 |
| Genus cell area | 38,486.850 (library-reported units) |
| Genus total power | 3.37072 mW |
| Displayed Genus setup-path slack | +1.550 ns |
| Pre-CTS setup WNS | -3.565 ns |
| Pre-CTS hold WNS | -0.076 ns |
| Optimised pre-CTS setup WNS | +0.020 ns |
| Post-CTS hold WNS | +0.037 ns |
| Post-route setup WNS | -0.077 ns |
| Post-route hold WNS | +0.040 ns |
| Final sign-off setup WNS | -0.004 ns |
| Final sign-off setup TNS | -0.081 ns |
| Final sign-off hold WNS | +0.040 ns |
| Connectivity verification | 0 violations, 0 warnings |

### Timing result

The post-route setup report and the final sign-off setup report are from separate reports/runs. The final sign-off report records 34 overall setup violations, while the register-to-register path group has a WNS of +0.668 ns with zero violations. Hold timing passes in the final sign-off report. Overall setup timing is not fully closed; 100 MHz is the applied clock target, not a demonstrated maximum operating frequency. More detail is available in [Timing_Analysis/README.md](Timing_Analysis/README.md).

## Automated simulation check

A GitHub Actions workflow also compiles the Verilog RTL and testbench with Icarus Verilog and checks the expected memory write. This is an additional automated check alongside the Cadence-based project verification. See the [workflow](.github/workflows/rtl-simulation.yml).

## Repository layout

```text
RTL/                         Verilog design modules
TB/                          Simulation testbench
Simulation/                  Instruction-memory program
FV_Results/                  Functional-verification screenshots
Synthesis/                   Genus synthesis screenshots and notes
Physical_Design/             Innovus implementation screenshots
Timing_Analysis/              Setup, hold and connectivity results
Constraints/                 Clock constraint
Reports/                     Report directory and notes
Documentation/               Project references and notes
Images/                      Screenshot inventory
```

## Scope and files not included

The repository contains RTL, a testbench, screenshots and the clock constraint. It does not currently include the native Cadence project database, proprietary technology libraries/PDK files, full native timing reports, or a binary GDSII streamout. The final-layout and GDS screenshots are visual evidence only; they are not the GDSII design file.

The functional testbench checks the supplied directed program's expected memory write. It should not be interpreted as exhaustive verification of every implemented instruction or full ISA compliance.

## References

See [Documentation/References.md](Documentation/References.md) for the book and Cadence tool references used in the project. The referenced textbook is not included in this repository.
