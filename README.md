# AstraRV — 32-bit RV32I Single-Cycle RISC-V Processor

![SystemVerilog](https://img.shields.io/badge/RTL-SystemVerilog-blue)
![ISA](https://img.shields.io/badge/ISA-RV32I%20subset-green)
![Architecture](https://img.shields.io/badge/Microarchitecture-Single--cycle-orange)
![Simulation](https://img.shields.io/badge/Simulation-ModelSim-informational)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

AstraRV is a modular, 32-bit **single-cycle RISC-V processor** implemented in SystemVerilog. The project is organized around a bottom-up RTL workflow: individual datapath and control blocks are developed and simulated before integration into the processor.

The repository contains the RTL, simulation testbench, waveform artifacts, and a separate record of the Cadence synthesis and physical-design work.

> **Scope:** The currently documented implementation is an RV32I *instruction subset*, not a claim of complete compliance with every instruction and privileged feature in the RV32I architecture specification.

## Project visuals

The images below are selected directly from the physical-design evidence included in this repository.

<p align="center">
  <img src="physical_design/screenshots/01-synthesized-schematic.png" alt="Synthesized AstraRV schematic in Cadence Genus" width="760">
  <br>
  <em>Synthesized design view</em>
</p>

<p align="center">
  <img src="physical_design/screenshots/09-standard-cell-placement.png" alt="AstraRV standard-cell placement in Innovus" width="760">
  <br>
  <em>Standard-cell placement</em>
</p>

<p align="center">
  <img src="physical_design/screenshots/17-layout-after-filler-insertion.png" alt="AstraRV layout after filler-cell insertion" width="760">
  <br>
  <em>Layout view after filler-cell insertion</em>
</p>

[Browse all 18 physical-design screenshots](physical_design/screenshots/README.md).

## At a glance

| Item | Current project record |
|---|---|
| ISA / data width | 32-bit RISC-V, RV32I subset |
| Microarchitecture | Single-cycle |
| RTL | SystemVerilog |
| Simulation | ModelSim |
| FPGA compatibility | Intel FPGA-compatible RTL (as documented) |
| Documented implemented instructions | 22 |
| Physical-design flow | Cadence Genus and Innovus; 90 nm setup reported |

## Implemented instruction subset

The project README and verification summary document the following 22 instructions:

| Group | Instructions |
|---|---|
| R-type | `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL`, `SRL`, `SRA`, `SLT`, `SLTU` |
| I-type ALU | `ADDI`, `ANDI`, `ORI`, `XORI`, `SLLI`, `SRLI`, `SRAI`, `SLTI`, `SLTIU` |
| Memory | `LW`, `SW` |
| Branch | `BEQ` |

Instructions outside this documented subset should be treated as **not yet documented as implemented**. The roadmap below lists possible extensions.

## Architecture overview

The following block diagram is based on the instantiated modules and connections in `rtl/core/astrarv_single_cycle_cpu.sv`.

```mermaid
flowchart TD
    PC["astrarv_pc"] --> IMEM["astrarv_imem"]
    IMEM --> DEC["astrarv_decoder"]
    DEC --> CTRL["astrarv_control"]
    DEC --> IMM["astrarv_imm_gen"]
    DEC --> RF["astrarv_regfile"]
    CTRL --> ALUCTRL["astrarv_alu_control"]
    CTRL --> RF
    CTRL --> DMEM["astrarv_dmem"]
    CTRL --> BR["astrarv_branch_unit"]
    IMM --> OPMUX["astrarv_operand_mux"]
    RF --> OPMUX
    RF --> ALU["astrarv_alu"]
    OPMUX --> ALU
    ALUCTRL --> ALU
    ALU --> DMEM
    ALU --> WBMUX["astrarv_writeback_mux"]
    DMEM --> WBMUX
    WBMUX --> RF
    PC --> BR
    IMM --> BR
    ALU --> BR
    BR --> PC
```

The branch unit selects the next PC using the current PC, generated immediate, branch control, and ALU zero result. The ALU result is also used as the data-memory address. The write-back mux selects between the ALU result and memory read data before writing the register file.

## RTL building blocks

The documented design is divided into these functional blocks:

- Program counter and instruction memory
- Instruction decoder and main control
- Immediate generator
- ALU control and arithmetic logic unit
- Register file
- Operand selection / multiplexing
- Data memory and write-back selection
- Branch decision logic
- Single-cycle CPU top-level integration

RTL source files are under [`rtl/`](rtl/).

## Repository layout

```text
AstraRV-32-bit-RISCV-Processor/
├── rtl/core/               # Synthesizable SystemVerilog design
├── tb/core/                # Integrated simulation testbench
├── waveforms/              # Simulation waveforms and visual artifacts
├── physical_design/        # Synthesis / physical-design reports and screenshots
│   ├── README.md
│   ├── results.md
│   └── screenshots/
├── modelsim.do             # ModelSim compile, simulate and waveform setup
├── .gitignore
├── LICENSE
└── README.md
```

## Simulation

### Requirements

- ModelSim / QuestaSim with SystemVerilog support
- Run the simulation from the repository root so the relative RTL and testbench paths resolve correctly

### Run

At the ModelSim/QuestaSim transcript prompt:

```tcl
do modelsim.do
```

The script compiles the SystemVerilog files under `rtl/core/` and `tb/core/`, launches the testbench using `vsim work.astrarv_single_cycle_cpu_tb`, adds the simulation hierarchy to the Wave window, and runs the testbench to completion.

If ModelSim reports that the top-level module cannot be found, check the module declaration in the testbench and update the `vsim work.<testbench_module>` line in `modelsim.do` to match it exactly.

## Verification record

The integrated testbench is `tb/core/astrarv_single_cycle_cpu_tb.sv`. The current instruction-memory initialization in `rtl/core/astrarv_imem.sv` loads a fixed I-type program, and the testbench checks the resulting values in registers `x1` through `x9`. It prints `ALL TESTS PASSED` when its active register checks report no mismatches.

The source also contains commented-out example programs for other instruction groups. Those examples should not be treated as active tests: the current testbench does not execute all 22 documented instructions in one run, and its memory-check task is not currently enabled in the active test sequence.

This README describes the checks visible in the current source; it is not an independent simulator run. For reproducible verification, run the supplied script in ModelSim / QuestaSim and inspect the transcript. Additional automated tests are still needed for broader instruction and corner-case coverage.

## Waveforms

The [`waveforms/`](waveforms/) directory preserves simulation waveform and visual verification artifacts. See its [README](waveforms/README.md) for context. Waveforms are useful for debugging and signal inspection, but should be interpreted together with the testbench and its pass/fail output.

## Synthesis and physical-design work

A separate physical-design section records the reported Cadence Genus and Innovus flow:

- [Physical-design overview](physical_design/README.md)
- [Detailed reported results](physical_design/results.md)
- [18-image screenshot index](physical_design/screenshots/README.md)

Selected reported metrics include 3,372 synthesis leaf cells, a Genus-reported cell area of 33,979.512 (unit not specified), estimated total power of 2.85254 mW, and 624 CTS sinks. The records also document routing, filler insertion, and GDSII StreamOut completion.

**Important qualification:** the captured timing reports span different stages and do not all show the same result. The repository therefore does not claim final timing sign-off, DRC/LVS closure, or tapeout readiness. See the detailed results page for the context and limitations of each metric.

## Tools

- SystemVerilog
- ModelSim
- Cadence Genus
- Cadence Innovus
- Git and GitHub

## Roadmap

Potential future extensions, subject to design and verification work:

- Additional branch instructions: `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`
- Jump instructions: `JAL`, `JALR`
- Upper-immediate instructions: `LUI`, `AUIPC`
- Five-stage pipelining, including hazard detection and forwarding
- AXI4 interface and instruction/data caches
- A more advanced verification environment with assertions, functional coverage, and constrained-random testing

These are roadmap items, not claims about the current implementation.

## License

This project is distributed under the [MIT License](LICENSE).

## Author

**Ram Kumar B**  
B.Tech, Electronics and Communication Engineering  
VIT Chennai
