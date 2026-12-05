# VHDL Basics for C/C++/Python Programmers

Welcome to VHDL! Since you are in your 2nd year of ECAM at NSUT and already know C, C++, and Python, learning VHDL requires a slight shift in mindset.

## The Biggest Difference: Hardware vs. Software

*   **C / C++ / Python:** You write **Software**. Code executes **sequentially** (line 1, then line 2, then line 3).
*   **VHDL:** You design **Hardware**. VHDL stands for VHSIC Hardware Description Language. You are not writing a program that runs on a CPU; you are describing digital circuits (wires and gates). By default, things happen **concurrently** (at the same time).

## The Anatomy of a VHDL File

A VHDL program generally has three main parts. Think of them like this:

### 1. Library Declarations (Like `#include` or `import`)
Just like `#include <iostream>` in C++ or `import math` in Python, you need to include standard libraries in VHDL.
```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
```

### 2. The `Entity` (Like a Function Declaration or Interface)
The `entity` describes the "black box" view of your circuit. It only defines the inputs and outputs (the pins of your chip). It's very similar to a function signature in C/C++.
```vhdl
-- C++ equivalent: void myGate(bool a, bool b, bool &out);

entity MyGate is
    Port ( a : in  STD_LOGIC;  -- Input pin
           b : in  STD_LOGIC;  -- Input pin
           y : out STD_LOGIC); -- Output pin
end MyGate;
```
*Note: `STD_LOGIC` is the standard data type for a bit (0 or 1, plus some other hardware states like 'Z' for high impedance).*

### 3. The `Architecture` (Like the Function Body)
The `architecture` describes the internal workings of the black box. How do the inputs connect to the outputs?
```vhdl
-- C++ equivalent: out = a & b;

architecture Behavioral of MyGate is
begin
    y <= a and b; -- The '<=' operator assigns a value to a signal.
end Behavioral;
```

## Key Concept: Concurrency

In Python:
```python
x = a & b
y = c & d
```
`x` gets calculated first, then `y` gets calculated.

In VHDL:
```vhdl
x <= a and b;
y <= c and d;
```
These two lines represent physical gates wired to inputs. They execute **at the exact same time**. The order of these lines in your architecture does not matter!

## When do we need Sequential execution in VHDL? (The `process` block)
Sometimes you need things to happen step-by-step, especially when dealing with clocks and memory (like Flip-Flops). For this, VHDL uses a `process` block. Inside a `process`, statements execute sequentially, just like in C++.

Check out the folders in this directory to see real examples comparing C++ concepts to VHDL!
