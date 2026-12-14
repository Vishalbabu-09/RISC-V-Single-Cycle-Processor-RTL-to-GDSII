# RTL-to-GDSII Implementation of a 32-bit Single-Cycle RISC-V Processor

A course project documenting the RTL implementation, functional-verification flow, logic synthesis and physical-design implementation of a 32-bit single-cycle RISC-V processor using Verilog HDL and Cadence EDA tools.

> **Project status:** RTL files in this repository are reconstructed from the source-code figures in the accompanying project report. They are a working transcription in progress and must be independently compiled and verified against the original reference implementation before being treated as a verified release. The original instruction-memory image and native Cadence run files were not supplied as separate source files.

## Project overview

The processor is organised around a controller and datapath. The datapath includes the program counter, adders, register file, immediate-extension logic, ALU and multiplexers. The system wrapper connects the processor core to instruction and data-memory models.

The project report documents the ASIC flow using a 90 nm GPDK technology setup, from RTL simulation and synthesis through floorplanning, power planning, placement, clock-tree synthesis, routing, timing analysis and final layout/streamout configuration.

## Design architecture

- **Processor:** 32-bit single-cycle RISC-V
- **RTL language:** Verilog HDL
- **Technology context:** 90 nm GPDK
- **Clock constraint:** 10 ns (100 MHz target)
- **Simulation:** Cadence NCLaunch
- **Synthesis:** Cadence Genus
- **Physical design:** Cadence Innovus

### RTL module overview

| Module | Responsibility |
|---|---|
| `top` | System wrapper connecting the core and memories |
| `riscvsingle` | Processor core; connects controller and datapath |
| `controller` | Combines main and ALU decoding; derives PC source control |
| `maindec` | Generates instruction-level control signals |
| `aludec` | Selects ALU operation from opcode/function fields |
| `datapath` | PC logic, register file, immediate generation, ALU and write-back |
| `alu` | Arithmetic/logic operations and zero indication |
| `regfile` | 32 × 32-bit register bank with two reads and one write |
| `extend` | I-, S-, B- and J-type immediate extension |
| `adder` | 32-bit addition |
| `mux2`, `mux3` | Two- and three-input bus selection |
| `flopr`, `flopenr` | Resettable register and resettable enable register |
| `imem`, `dmem` | Instruction- and data-memory models |

## Functional verification

The report describes an NCLaunch testbench that generates a clock, applies reset and checks observed data-memory writes. One documented expected condition is a write of decimal value **25** to byte address **100**.

The report identifies the instruction-memory image as `riscvtest.txt`, but its complete hexadecimal contents are not available as editable text in the report. The repository currently includes a clearly marked placeholder rather than invented program data. Consequently, the reconstructed testbench is not yet independently reproducible from this repository alone.

Functional-verification screenshots and additional evidence belong in [FV_Results](FV_Results/).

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

Stage-specific evidence should be placed in [Synthesis](Synthesis/), [Physical_Design](Physical_Design/), [Timing_Analysis](Timing_Analysis/) and [Reports](Reports/).

## Reported results

The following values are transcribed from the submitted project report. They are **report-derived observations**, not a fresh tool rerun performed from this GitHub repository.

| Metric | Reported value |
|---|---:|
| Technology | 90 nm GPDK |
| Clock period / target | 10 ns / 100 MHz |
| Genus mapped cell count | 3,388 |
| Genus cell area | 38,486.850 library-reported units (unit not printed) |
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

### Timing interpretation and limitation

The post-route setup WNS (-0.077 ns) and the final sign-off setup WNS (-0.004 ns) are from **separate reports/runs**; the report does not establish them as consecutive stages of one optimisation sequence. The final sign-off report records 34 setup violations in the overall view, while its register-to-register subset has WNS +0.668 ns and zero violations. Hold timing passes in the final sign-off report, but overall setup timing is **not fully closed**. Therefore, the 10 ns constraint is a target and must not be represented as fully signed off across all path groups.

See [Timing_Analysis](Timing_Analysis/) for the stage-by-stage values and notes.

## Repository structure

```text
.
├── RTL/                 # Individual Verilog source files
├── TB/                  # Verilog testbench
├── Simulation/          # Instruction-memory image / simulation inputs
├── FV_Results/          # Functional-verification evidence
├── Synthesis/            # Genus evidence and summaries
├── Physical_Design/      # Innovus implementation evidence
├── Timing_Analysis/      # Setup/hold timing observations
├── Reports/              # Native tool reports, when available
├── Constraints/          # SDC constraints, when available
├── Images/               # Architecture and selected project images
└── Documentation/        # Project report and references
```

## References

1. Sarah L. Harris and David Money Harris, *Digital Design and Computer Architecture, RISC-V Edition*, Elsevier, 2022, Chapter 7, “Microarchitecture”, pp. 393–488.
2. Cadence Design Systems, Genus Synthesis Solution and Innovus Implementation System tool reports and views supplied with the experiment, October 2026.

The RTL was adapted from faculty-recommended SystemVerilog reference material and converted into Verilog HDL for this project. The cited book is not redistributed in this repository.

## Important repository notes

- Source files are reconstructed from report screenshots; check each module against the original source before reuse.
- The instruction-memory hex file is a placeholder until the exact original program image is recovered.
- The native SDC and raw Cadence report files were not supplied separately; do not treat report summaries as raw tool outputs.
- Do not upload proprietary PDK files, licensed standard-cell libraries, Cadence installation files or other restricted materials.
- The project report should be redacted before its PDF is added under `Documentation/`.
- No open-source license is applied because source provenance and redistribution permissions need to be confirmed.
