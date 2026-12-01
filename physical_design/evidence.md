# Evidence and Interpretation Notes

## Source document

The physical-design documentation is based on the supplied 12-page report, **DA 3 - RISC-V SINGLE-CYCLE CPU: SYNTHESIS & PHYSICAL DESIGN**.

## Evidence map

| Report pages | Evidence covered |
|---|---|
| 1–3 | Design/tool setup, Genus area, synthesized schematic and synthesis critical path |
| 4 | Genus estimated power report |
| 5–6 | Power-grid / special-routing, I/O pin and standard-cell placement views |
| 7 | Pre-CTS setup and hold timing |
| 8 | CTS statistics and post-CTS hold timing |
| 9–10 | Post-CTS optimization summaries, separate PreRoute setup report, signal routing and filler-cell layout |
| 11 | GDSII export configuration and StreamOut completion log |
| 12 | Consolidated results and report conclusion |

## Interpretation rules used in this directory

1. Synthesis results and physical-design results are identified by their reported stage.
2. Pre-CTS, post-CTS optimization, and separate PreRoute timing summaries are not merged into one timing result.
3. The cell-area value is reproduced as reported; an area unit is not invented where the source does not identify it.
4. The pre-CTS default-view TNS and exact pre-CTS hold WNS are not stated because they are not sufficiently legible in the source's written evidence.
5. Layout screenshots are treated as visual evidence of implementation progress, not as proof of DRC/LVS or electrical sign-off.
6. GDSII StreamOut completion is reported as confirmed because the terminal log displays the completion message and the report records the instance count.

## Sign-off items not established by the supplied report

The supplied report does not provide clear final sign-off evidence for:

- A single final timing report tied to the final routed checkpoint and intended parasitics.
- DRC clean status.
- LVS clean status.
- Antenna-rule closure.
- IR-drop and electromigration sign-off.
- Tapeout readiness.

These are listed as evidence gaps, not as claims that the checks failed.
