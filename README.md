# RTL-to-GDSII Implementation of a 32-bit Single-Cycle RISC-V Processor

A course project documenting the RTL implementation, functional-verification flow, logic synthesis and physical-design implementation of a 32-bit single-cycle RISC-V processor using Verilog HDL and Cadence EDA tools.

> **Source and verification note:** The supplied archive contained screenshots of the Verilog modules and the hexadecimal instruction-memory program. The editable RTL files in this repository were transcribed/reconstructed from those screenshots. The current RTL and testbench compile and pass the expected memory-write simulation using Icarus Verilog in GitHub Actions. This is an independent functional check, not a rerun of the original Cadence NCLaunch/Genus/Innovus flow.

## Project overview

The design is a 32-bit single-cycle RISC-V processor organised into a controller and datapath. The datapath includes the program counter, adders, register file, immediate-extension logic, ALU and multiplexers. The top-level wrapper connects the processor core to instruction and data-memory models.

The project report documents an RTL-to-GDSII implementation study in a 90 nm GPDK technology setup, including functional simulation, Genus synthesis, and Innovus floorplanning, power planning, placement, clock-tree synthesis, routing, timing analysis and connectivity verification.

## Tools and technologies

- Verilog HDL
- Cadence NCLaunch — RTL simulation and functional verification
- Cadence Genus — logic synthesis and technology mapping
- Cadence Innovus — physical-design implementation
- 90 nm GPDK technology context

## Architecture and RTL modules

| File | Function |
|---|---|
| `RTL/top.v` | System wrapper connecting processor core and memories |
| `RTL/riscvsingle.v` | Single-cycle processor core |
| `RTL/datapath.v` | PC logic, register file, immediate generation, ALU and write-back |
| `RTL/controller.v` | Main/ALU decoder integration and control-signal generation |
| `RTL/maindec.v` | Main instruction decoder |
| `RTL/aludec.v` | ALU operation decoder |
| `RTL/alu.v` | Arithmetic/logic operations and zero flag |
| `RTL/regfile.v` | 32-entry register file with two read ports and one write port |
| `RTL/extend.v` | I-, S-, B- and J-type immediate extension |
| `RTL/adder.v` | 32-bit adder |
| `RTL/mux2.v`, `RTL/mux3.v` | Two- and three-input multiplexers |
| `RTL/flopr.v`, `RTL/flopenr.v` | Resettable register and resettable enabled register |
| `RTL/imem.v`, `RTL/dmem.v` | Instruction- and data-memory models |

The testbench is in `TB/testbench.v`. The instruction-memory contents transcribed from the supplied `riscvtest.png` source screenshot are in `Simulation/riscvtest.txt`.

## Functional verification

The NCLaunch testbench applies reset, generates a 10 ns clock period and checks data-memory write behaviour. The expected success condition shown in the source screenshot is a write of decimal **25** to address **100**. The testbench also checks for an unexpected write at address **96**.

The project archive includes screenshots named `functionalverification.png` and `Postsyn FV.png`. The editable testbench and instruction-memory program are provided as source files. An automated Icarus Verilog run compiles the complete RTL hierarchy and passes the expected write check: `Simulation succeeded: Wrote 25 to address 100`. The original Cadence environment has not been rerun as part of this repository check.

## Automated RTL check

A GitHub Actions workflow at `.github/workflows/rtl-simulation.yml` installs Icarus Verilog, compiles all RTL modules with the testbench, runs the simulation and checks for the expected memory write. The latest completed run passed. [View the workflow run](https://github.com/Vishalbabu-09/RISC-V-Single-Cycle-Processor-RTL-to-GDSII/actions/workflows/rtl-simulation.yml).

## ASIC implementation flow

1. RTL hierarchy and Verilog implementation
2. Functional simulation using Cadence NCLaunch
3. Logic synthesis and technology mapping using Cadence Genus
4. Floorplanning and power planning using Cadence Innovus
5. Standard-cell placement
6. Clock Tree Synthesis (CTS)
7. Routing
8. Setup/hold timing and connectivity analysis
9. Final layout and GDSII streamout configuration

## Reported implementation results

These values are transcribed from the submitted project report and tool screenshots. They are **reported project results**, not a fresh rerun from this GitHub repository.

| Metric | Reported value |
|---|---:|
| Technology | 90 nm GPDK |
| Clock period / target frequency | 10 ns / 100 MHz |
| Genus mapped cell count | 3,388 |
| Genus cell area | 38,486.850 (library-reported units; unit not specified) |
| Genus total power | 3.37072 mW |
| Displayed Genus setup-path slack | +1.550 ns |
| Pre-CTS setup WNS | -3.565 ns |
| Pre-CTS hold WNS | -0.076 ns |
| Optimised pre-CTS setup WNS | +0.020 ns |
| Post-CTS hold WNS | +0.037 ns |
| Post-route setup WNS | -0.077 ns |
| Post-route hold WNS | +0.040 ns |
| Separate final sign-off setup WNS | -0.004 ns |
| Final sign-off setup TNS | -0.081 ns |
| Final sign-off hold WNS | +0.040 ns |
| Connectivity verification | 0 violations, 0 warnings |

### Timing interpretation

The post-route setup result (-0.077 ns) and the final sign-off setup result (-0.004 ns) are from separate reports/runs; the report does not establish them as consecutive stages of one optimisation sequence. The final sign-off report records 34 overall setup violations. Its register-to-register path group has WNS +0.668 ns and zero violations. Hold timing passes in the final sign-off report, but overall setup timing is **not fully closed**. Therefore, 100 MHz is the applied target, not a fully signed-off maximum operating frequency.

See `Timing_Analysis/README.md` for the stage-by-stage observations.

## Evidence included in the supplied project archive

The uploaded `RISC-V_100MHz.zip` contains screenshots for the RTL source, verification, synthesis, physical-design stages and timing. Their original filenames are indexed in `Images/README.md`. The screenshots are useful evidence of the reported work; they are distinct from the editable Verilog source files.

## Repository structure

```text
.
├── RTL/                 # Individual Verilog source files
├── TB/                  # Verilog testbench
├── Simulation/          # Instruction-memory hex program
├── FV_Results/          # Functional-verification evidence
├── Synthesis/           # Genus synthesis evidence
├── Physical_Design/     # Innovus implementation stages
├── Timing_Analysis/     # Setup/hold timing observations
├── Reports/             # Native tool reports, when available
├── Constraints/         # Constraint evidence and SDC notes
├── Images/              # Screenshot inventory and architecture images
└── Documentation/       # Project report and references
```

## References

See [Documentation/References.md](Documentation/References.md) for the academic and tool references.

## Notes and limitations

- RTL source files were reconstructed from the supplied source screenshots; verify them against the original source and run them in the intended Cadence environment before reuse.
- The supplied archive includes the instruction-memory image, now transcribed into `Simulation/riscvtest.txt`.
- The original native SDC and complete native Genus/Innovus report files were not supplied as separate editable files.
- Do not upload proprietary PDK files, licensed standard-cell libraries, Cadence installation files or other restricted materials.
- The public project report should be the redacted copy, not a copy containing personal identifiers.
- No open-source licence is applied because source provenance and redistribution permissions have not been established.
