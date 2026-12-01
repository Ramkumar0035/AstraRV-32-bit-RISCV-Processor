# AstraRV Physical Design

## Overview

This directory documents the synthesis and ASIC physical-implementation results for the AstraRV 32-bit RV32I single-cycle RISC-V CPU. The documented design/module name in the supplied implementation evidence is `riscvsingle`.

The flow was carried out using Cadence Genus for synthesis and Cadence Innovus for physical implementation. This documentation is intentionally separate from the RTL, simulation, architecture, and verification material already present in the repository.

> **Evidence policy:** Values below are transcribed from the supplied 12-page physical-design report. Results from different implementation stages are kept separate. A screenshot of a layout stage is not treated as proof of sign-off or design-rule closure.

## Directory contents

- [Physical design results](results.md) — tool setup, synthesis metrics, power, timing, CTS, routing and GDSII results.
- [Evidence and interpretation notes](evidence.md) — how the reported values should be interpreted and which items remain unconfirmed.
- [Screenshot index](screenshots/README.md) — captions and links for the 18 physical-design screenshots in the repository.

## Flow covered

1. RTL synthesis and technology mapping in Genus.
2. Synthesis area, timing and estimated-power review.
3. Power planning and I/O pin placement in Innovus.
4. Standard-cell placement.
5. Pre-CTS setup and hold timing analysis.
6. Clock-tree synthesis (CTS).
7. Post-CTS setup/hold analysis and optimization.
8. Special routing, signal routing and filler-cell insertion.
9. GDSII StreamOut.

## Key reported results

| Metric | Reported value |
|---|---:|
| Synthesis leaf-cell count | 3,372 |
| Genus cell area | 33,979.512 (library-reported units) |
| Genus estimated total power | 2.85254 mW |
| Genus critical-path slack | 9 ps |
| CTS sinks | 624 |
| CTS clock buffers | 40 CLKBUFX4 |
| Displayed CTS skew | 0.047 ns |
| GDSII StreamOut instances | 7,886 |
| StreamOut status | Completed |

The timing reports contain different values at different stages. In particular, the pre-CTS and separate PreRoute reports show negative setup slack, while captured post-CTS optimization summaries show positive setup slack for their reported views. These are not interchangeable snapshots. See [results](results.md) before drawing conclusions about timing closure.

## Scope and limitations

The supplied report confirms that the design was taken through the physical-design stages shown and that GDSII StreamOut completed. It does **not** provide sufficient consistent evidence to claim final sign-off timing closure, DRC/LVS cleanliness, or tapeout readiness. Those claims are deliberately not made here.

## Source

Primary source: user-supplied report, **DA 3 - RISC-V SINGLE-CYCLE CPU: SYNTHESIS & PHYSICAL DESIGN** (12 pages). The report includes screenshots from the Genus and Innovus sessions and the StreamOut terminal log.
