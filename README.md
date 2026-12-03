# Lab 03: The Pipeline Detective

## Start in GitHub Codespaces

After accepting the Classroom assignment, open your repository and create a Codespace from `main`. Wait for setup to finish, then run:

```bash
make sim
```

The command builds the pipelined processor testbench and simulates the supplied `mystery.mem` program. It should create `dump.vcd` for inspection in Surfer.

## Overview

In this lab, you will investigate a mystery program running on the pipelined processor. The source assembly is not provided. Use the waveform to identify what the processor wrote back and to infer how the Execute stage produced those results.

**Prerequisites:** The five-stage pipeline (Fetch, Decode, Execute, Memory, Writeback) and basic ARM assembly concepts.

**Estimated time:** 45-60 minutes.

## Learning goals

By completing this lab, you will:

- Locate meaningful Writeback events in a processor waveform.
- Read cycle, destination-register, and result signals.
- Relate Execute-stage inputs and ALU results to later Writeback results.
- Support an assembly-level interpretation with evidence from multiple signals.

## The mystery

The supplied `mystery.mem` contains five instructions with `NOP` spacing. Use the processor's observable behavior to determine the destination registers, values, and likely operations. Do not edit the processor runtime or the memory image.

## Work through the lab

1. Run `make sim` from the repository root.
2. Open the generated `dump.vcd` in Surfer.
3. Use the signals listed in [`surfer_walkthrough.md`](surfer_walkthrough.md) to trace the program.
4. Record your observations and reasoning in [`analysis.md`](analysis.md).

The simulation uses the pipelined `test_Educore` testbench, not the single-cycle processor. A fetch event and its Writeback event occur in different cycles, so use the stage signals and cycle counter to keep your observations aligned.

## Submission

Commit and push your completed `analysis.md` to your Classroom repository:

```bash
git add analysis.md
git commit -m "Complete Lab 03 pipeline analysis"
git push
```

## Troubleshooting

- If `make sim` reports that `iverilog` or `vvp` is missing, wait for Codespace setup to finish. The `.devcontainer` configuration installs these tools.
- If the command fails for another reason, copy the full command and error text before asking for help.
- If Surfer shows unfamiliar values, check that you opened the newly generated `dump.vcd`, selected the intended scope, and set signal display formats appropriately.
- Use the cycle counter and the same cursor position when comparing related signals. Different instructions occupy different pipeline stages at the same time.

## Connection to the next lab

Lab 04 builds on reading pipeline waveforms and asks you to reason about data hazards and instruction spacing.
