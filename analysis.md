# Lab 03: The Pipeline Detective

**Student name:** Aiden Ashby

## Instructions

1. Run `make sim` from the repository root.
2. Open the generated `dump.vcd` in Surfer.
3. Use Writeback and Execute signals to investigate the five mystery instructions.
4. Record what you observed. Explain any interpretation with evidence from the waveform.

## Clue collection

Use `WB_write_en` to locate each meaningful register write. At each event, record the cycle, destination register, and value. Register addresses may appear in hexadecimal or decimal. For example, `0xa` is register `X10`.

| Instruction # | Cycle reaching WB | Destination register (`WB_rd_addr`) | Value written (`WB_ex_out`) |
|---|---:|---|---:|
| 1 | 5| 9| 7|
| 2 | 9| 10| 12|
| 3 | 13| 11| 19|
| 4 | 17| 12| 15|
| 5 | 21| 13| 15|

If a value does not match your expectations, record what appeared and check the signal format, scope, and cursor position before changing your answer.

## Datapath deduction

### Instruction 3

Inspect the Execute-stage activity for Instruction 3 and compare it with the corresponding Writeback result.

**What values entered the ALU? Identify the signals you used.**

> Answer: alu_out 19

**What operation best explains those inputs and the result? Show the calculation or logical relationship.**

> Answer: based on the EX_exec_m = 12 and the EX_exec_n = 7 while the alu_out = 19, this is likely an ADD opcode.

### Instruction 4

**What Execute-stage evidence supports your interpretation of Instruction 4?**

> Answer: Based on the EX_exec_m = 4 and the EX_exec_n = 19 while the alu_out = 15, this is probably a SUB opcode.

### Instruction 5

**What Execute-stage evidence supports your interpretation of Instruction 5?**

> Answer: The alu_out chose the value of EX_exe_n based on a comparison.

## Reading the waveform yourself

These questions require you to inspect your own waveform.

**1. What cycle does Instruction 1 reach Writeback? What cycle does Instruction 2 reach Writeback?**

> Instruction 1: Cycle 5
>
> Instruction 2: Cycle 9

**2. How many cycles apart are consecutive Writeback events? What in the program accounts for that spacing?**

> Answer: The five Writeback events occur at cycles 5, 9, 13, 17, and 21, so consecutive events are 4 cycles apart. The mystery program places three `NOP`s between each meaningful instruction, so a new instruction advances to Writeback once the pipeline completes the intervening instructions.

## Reconstructed instruction sequence

Write your best-supported assembly interpretation. Include the destination register and the source register or immediate for each instruction.

```assembly
// 1. MOVZ X9, #7
// 2. MOVZ X10, #12
// 3. ADD X11, X9, X10
// 4. SUB X12, X11, #4
// 5. MOV X13, X12
```

## Evidence and confidence

Which signals gave you the strongest evidence? Where are you least certain, and what additional signal or observation would help you decide?

> Answer: `WB_write_en`, `WB_rd_addr`, and `WB_ex_out` give the strongest evidence for the destination registers and results. `EX_exec_n`, `EX_exec_m`, `alu_out`, and earlier Writeback values connect the Execute and Writeback stages. The lowest confidence is Instruction 5, because a copy can be encoded in more than one equivalent register-operation form. The decoded instruction word or the processor's decoded control signals (`alu_cmd` and the register operands) would distinguish the exact encoding and confirm that it is a MOV/ORR alias.
