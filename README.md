# MIPS Assembly Calculator

An interactive command-line calculator written entirely in **MIPS Assembly**, developed for the Computer Architecture (Arquitetura de Computadores) course. The program demonstrates low-level programming concepts including register management, the call stack, loops, conditional branching, and memory-mapped arrays — all without any high-level language abstractions.

## Features

- **Arithmetic Operations:** Perform addition, subtraction, multiplication, and integer division (with optional remainder) on two user-provided integers.
- **Factorial:** Computes the factorial of a non-negative integer using an iterative loop. Handles edge cases for `0!`, `1!`, and negative inputs (displays an error message).
- **Fibonacci Series:** Prints the first N terms of the Fibonacci sequence, driven by a manual jump-loop (`j` instruction). Handles edge cases for 0 terms and negative inputs.
- **Operation History (Listing):** Tracks and displays all arithmetic operations performed in the current session using two parallel arrays — `ArrayInt` (stores operands and results) and `ArrayChar` (stores operator symbols like `+`, `-`, `*`, `/`).
- **Nested Menu System:** A two-level interactive menu (main menu → arithmetic sub-menu) implemented with the `beq` (branch if equal) instruction, with correct `$ra` save/restore via the stack for nested `jal` calls.

## Architecture & Key Concepts

This project practices the following low-level Computer Architecture concepts:

| Concept | Implementation |
|---|---|
| **Register conventions** | `$t0-$t2` for operands/results, `$s0-$s5` for persistent state/counters |
| **Call stack (`$sp`)** | Used to preserve `$ra` before nested `jal` calls and restore it on return |
| **Conditional branching** | `beq`, `bne`, `slt` for all menu dispatch and loop control |
| **Arithmetic instructions** | `add`, `sub`, `mult`/`mflo`, `div`/`mflo`/`mfhi` |
| **Memory arrays** | `ArrayInt` (word-aligned) and `ArrayChar` (byte-aligned) for session history |
| **Syscalls** | `li $v0, 1/4/5/10` for print integer, print string, read integer, and exit |

## Running the Program

The project targets the **MIPS32 ISA** and is designed to be run in the [**MARS MIPS Simulator**](http://courses.missouristate.edu/kenvollmar/mars/) (free, open-source, cross-platform).

1. Download and open **MARS** (`Mars4_5.jar`).
2. Go to **File → Open** and select `mips-calculator.asm`.
3. Press **F3** to assemble the program.
4. Press **F5** to run, or **F7** to step through instruction by instruction.

### Menu Overview

```
Main Menu:
  1. Arithmetic Operations  →  Sub-menu: Add / Subtract / Multiply / Divide / Return
  2. Factorial
  3. Fibonacci Series
  4. Operation History (Listing)
  5. Exit
```
