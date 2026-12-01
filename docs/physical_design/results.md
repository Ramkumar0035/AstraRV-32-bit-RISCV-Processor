# Physical Design Results

## 1. Design and tool information

| Item | Evidence from supplied report |
|---|---|
| Design | AstraRV 32-bit RV32I single-cycle CPU |
| Module name in implementation reports | `riscvsingle` |
| Synthesis tool | Cadence Genus Synthesis Solution 21.14 / 21.1 |
| Physical-design tool | Cadence Innovus Implementation System 21.15 |
| Design mode / technology | 90 nm |
| Analysis mode | MMMC OCV |
| Synthesis leaf cells | 3,372 |
| GDS format | GDSII / Stream |
| GDS database units | 2,000 DBU |

The report lists the tool versions as visible in its supplied evidence. The technology library name and the physical unit corresponding to the reported cell area are not identified in the legible report text.

## 2. Synthesis results — Cadence Genus

The Genus area report identifies the design as `riscvsingle`.

| Metric | Reported value |
|---|---:|
| Leaf-cell count | 3,372 |
| Cell area | 33,979.512 |
| Schematic terminals | 163 |
| Schematic nets | 3,483 |

The report does not show a separately populated net-area value. The cell-area value is therefore reproduced as displayed, without assigning an unsupported unit.

### Synthesis timing

The reported critical setup path starts at input `Instr[23]` and ends at `dp_pcreg_q_reg[31]/SE`.

| Metric | Reported value |
|---|---:|
| Slack | 9 ps |
| Data-path delay | approximately 8,645 ps |

The report describes logic feeding the ALU and a carry chain along this path. This is the Genus synthesis timing view and should not be conflated with the later Innovus timing summaries.

## 3. Estimated power — Genus

| Power component | Reported value |
|---|---:|
| Leakage | 1.85295 × 10⁻⁴ W |
| Internal | 2.40153 × 10⁻³ W |
| Switching | 2.65710 × 10⁻⁴ W |
| **Total estimated power** | **2.85254 × 10⁻³ W (2.85254 mW)** |

The report's displayed category breakdown attributes 79.65% to register-related power and 20.35% to logic. These are estimated values and depend on the activity and analysis assumptions used for that Genus report.

## 4. Power planning, I/O placement and standard-cell placement

The Innovus evidence includes the following implementation views:

- Power-distribution rings and stripes.
- Special-routing view.
- I/O pin placement.
- Standard-cell placement across the core.

These screenshots document the corresponding visual implementation stages. They do not independently establish power-integrity sign-off, DRC closure, or LVS correctness.

## 5. Pre-CTS timing

### Setup

The pre-CTS setup summary reports negative slack and setup-violating paths.

| Path group / view | WNS | TNS | Violating paths |
|---|---:|---:|---:|
| All | −3.205 ns | −1,240.3 ns | 706 |
| Reg-to-reg | −3.205 ns | −30.666 ns | 125 |
| Default | −0.427 ns | Not clearly legible | 706 |

The default-view TNS is not transcribed because the screenshot value is not sufficiently clear in the supplied report.

### Hold

The report contains a separate pre-CTS hold analysis screenshot. Its legible summary indicates positive WNS and zero TNS / violating paths for the shown hold view. The report does not provide a sufficiently clear numerical WNS transcription in its written summary, so no exact value is asserted here.

Setup and hold are separate timing checks and are reported independently.

## 6. Clock-tree synthesis

The Innovus CTS log reports:

| CTS metric | Reported value |
|---|---:|
| Clock sinks | 624 |
| Clock buffer cells | 40 CLKBUFX4 |
| Total clock wire length | 7,877.725 µm |
| Trunk wire length | 1,064.010 µm |
| Leaf wire length | 6,813.715 µm |
| Insertion-delay range | 0.438–0.485 ns |
| Displayed clock skew | 0.047 ns |

## 7. Post-CTS timing and optimization

The supplied report contains multiple post-CTS timing summaries. They are retained separately because they represent different captured reports / stages.

### Optimization setup summary

| View | Setup WNS |
|---|---:|
| All | 0.012 ns |
| Default | 0.012 ns |
| Reg-to-reg | 1.363 ns |

The same captured summary reports zero TNS and zero violating paths for the displayed setup views.

### Combined setup and hold summary

| Check | View | WNS |
|---|---|---:|
| Setup | All / Default | 0.007 ns |
| Setup | Reg-to-reg | 1.363 ns |
| Hold | All / Reg-to-reg | 0.083 ns |
| Hold | Default | 1.028 ns |

The displayed combined summary reports zero TNS and zero violating paths for the shown columns.

### Separate PreRoute setup report

Another screenshot, explicitly labeled Design Stage: PreRoute, reports:

| View | Setup WNS | Violating paths |
|---|---:|---:|
| All | −3.200 ns | 675 |
| Reg-to-reg | −0.461 ns | 125 |
| Default | −3.200 ns | 675 |

This report is not silently replaced by the positive values in the optimization summary. Its distinct stage / capture is preserved as shown in the supplied evidence.

### Post-CTS hold summary

The post-CTS hold report identifies the `best_case` view and reports:

| View | Hold WNS |
|---|---:|
| All / Reg-to-reg | 0.083 ns |
| Default | 1.036 ns |

The displayed summary reports zero TNS and zero violating paths.

## 8. Routing and final layout views

The report includes Innovus screenshots showing:

- Special routing.
- Signal routing after NanoRoute.
- Layout after filler-cell insertion.

These views provide visual evidence that the design proceeded through the shown routing and filler-insertion stages. The screenshots alone do not establish final DRC/LVS sign-off or manufacturing readiness.

## 9. GDSII StreamOut

The Innovus GDS/OASIS export dialog is configured for GDSII / Stream output.

| StreamOut item | Reported value |
|---|---|
| Output-file field | `riscv_gds` |
| Structure name | `riscvsingle` |
| GDS version | 3 |
| Database units | 2,000 DBU |
| Instances in StreamOut log | 7,886 |
| Terminal completion message | `Streamout is finished!` |

The terminal log confirms completion of the StreamOut operation.

## 10. Results summary

| Stage / metric | Observed result |
|---|---|
| Synthesized design | `riscvsingle` |
| Genus leaf-cell count | 3,372 |
| Genus cell area | 33,979.512 (unit not specified in legible report) |
| Genus estimated total power | 2.85254 × 10⁻³ W |
| Genus critical-path slack | 9 ps |
| Pre-CTS setup WNS | −3.205 ns (all / reg-to-reg); −0.427 ns (default) |
| Post-CTS optimization setup WNS | 0.012 ns (all / default); 1.363 ns (reg-to-reg) in one captured summary |
| Combined post-CTS setup WNS | 0.007 ns (all / default); 1.363 ns (reg-to-reg) |
| Post-CTS hold WNS | 0.083 ns (all / reg-to-reg); 1.036 ns (default) in the hold summary |
| CTS sinks / buffers | 624 sinks; 40 CLKBUFX4 buffers |
| GDS StreamOut | Completed; GDS version 3; 2,000 DBU; 7,886 instances |

## 11. Engineering interpretation

The supplied screenshots cover synthesis, power planning, I/O placement, standard-cell placement, CTS, timing analysis, routing, filler-cell insertion and GDSII StreamOut.

The timing evidence is mixed across the captured stages. Pre-CTS and the separate PreRoute setup report show negative slack and setup violations. Other post-CTS optimization summaries show positive setup slack and zero violations for the views shown. Since these reports are not demonstrated to come from one identical final checkpoint with consistent constraints and parasitics, they should not be combined into a single claim of timing closure.

The available evidence confirms GDSII StreamOut completion. It does not, by itself, confirm final sign-off timing closure, DRC/LVS pass status, antenna closure, IR-drop / EM sign-off, or tapeout readiness.

## Source

Transcribed from the user-supplied 12-page report: **DA 3 - RISC-V SINGLE-CYCLE CPU: SYNTHESIS & PHYSICAL DESIGN**. Values are included only where legible in the supplied report; unclear values are explicitly marked as such.
