# Lab 03 Surfer Walkthrough

Use this guide after running `make sim` and opening the generated `dump.vcd` in Surfer. It describes a method for collecting evidence, but does not provide the mystery program's answers.

## 1. Add the signals you need

Expand the hierarchy and add these signals to the waveform:

### Testbench

- `test_Educore.core_clk`
- `test_Educore.cycle_count`

### Processor instance `test_Educore.educore`

- `WB_write_en`
- `WB_rd_addr`
- `WB_ex_out`
- `EX_exec_a`
- `EX_exec_n`
- `EX_exec_m`
- `alu_out`

You may also add registers from `register_file` after identifying their addresses from `WB_rd_addr`.

## 2. Find the Writeback events

Zoom out until you can see the complete simulation. Use `WB_write_en` to locate events where an instruction writes a register. At each event, place the cursor on the signal transition and record:

- the corresponding `cycle_count`
- the destination in `WB_rd_addr`
- the result in `WB_ex_out`

Enter the observations in the clue-collection table in `analysis.md`. The five meaningful instructions should produce five register-write events. Do not treat the `NOP`s as mystery instructions.

## 3. Set the signal display format

Surfer may display a signal in binary, hexadecimal, or decimal. Choose a format that makes the values easy for you to compare, and keep the format consistent while recording results. Register addresses are often easiest to read in hexadecimal or decimal.

If a value looks unexpectedly large or unfamiliar, first check its display format. Do not convert or reinterpret the value until you know how Surfer is displaying it.

## 4. Use Writeback to identify a completed instruction

At a Writeback event, `WB_rd_addr` tells you which register is written and `WB_ex_out` tells you the value written. These signals reveal the destination and result, but they may not reveal the operation or all of its source operands.

Record the observation before forming an assembly guess. A single result can often be explained by more than one instruction, so look for additional evidence.

## 5. Relate Execute to Writeback

The Execute-stage signals and `alu_out` help explain how a result was produced. A pipelined processor works on several instructions at once, so the Writeback and Execute signals at one cursor position can belong to different instructions.

To follow one instruction:

1. Identify its Writeback event and note the cycle and result.
2. Move the cursor to the earlier time when that instruction occupied Execute.
3. Read the Execute-stage inputs and `alu_out` at that time.
4. Compare the Execute result with the later Writeback value.
5. Use earlier Writeback events to help identify values that came from previously written registers.

Do not expect the `WB_*` signals to continue describing the same instruction after moving to its earlier Execute-stage activity. Track each stage separately using the cycle counter and the signal values.

## 6. Test an assembly hypothesis

For each mystery instruction, ask:

- Which register receives the result?
- What operand values appear in Execute?
- Does `alu_out` fit an arithmetic or logical operation on those values?
- Does the later Writeback event carry that result to the destination register?
- Does the hypothesis also fit what earlier instructions wrote?

Record your reasoning in `analysis.md`. If more than one interpretation seems possible, state what evidence supports each and what would distinguish them.

## 7. Cross-check with the register file

After identifying destination registers, add the corresponding entries under `register_file` to the waveform. Confirm that each register changes when its Writeback event occurs and that the new value agrees with `WB_ex_out`.

## Common troubleshooting

- **No waveform appears:** Confirm that `make sim` completed successfully and that you opened the newly generated `dump.vcd` from the repository root.
- **Signals look unrelated:** Confirm that you selected the `test_Educore.educore` processor instance and the signal names listed above.
- **Values look wrong:** Check whether Surfer is using binary, hexadecimal, signed decimal, or unsigned decimal display.
- **Execute and Writeback do not appear to match:** Remember that they can describe different instructions at the same time. Use the cycle counter to trace the earlier Execute event and later Writeback event for the instruction.
- **You cannot identify a single operation:** Use the operand values, ALU result, destination, and earlier Writeback results together. Do not rely on the final value alone.
