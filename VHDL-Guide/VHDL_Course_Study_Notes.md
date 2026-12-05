# VHDL Programming — Complete Course Study Notes
> Structured, bulleted study notes with VHDL syntax & circuit implementations extracted from all 48 lectures of the Neso Academy VHDL Programming playlist.
> Playlist: https://youtube.com/playlist?list=PLBlnK6fEyqRgVsLjXV5gvusRhGAvqBOGn

## Table of Contents

- [Lecture 01: VHDL Programming – Course Announcement](#lecture-01-vhdl-programming--course-announcement)
- [Lecture 02: Introduction to VHDL Programming](#lecture-02-introduction-to-vhdl-programming)
- [Lecture 03: VHDL Fundamentals](#lecture-03-vhdl-fundamentals)
- [Lecture 04: History of VHDL](#lecture-04-history-of-vhdl)
- [Lecture 05: Digital Design Flow](#lecture-05-digital-design-flow)
- [Lecture 06: VHDL vs. C vs. Verilog](#lecture-06-vhdl-vs-c-vs-verilog)
- [Lecture 07: EDA Tools for VHDL](#lecture-07-eda-tools-for-vhdl)
- [Lecture 08: Xilinx Vivado Installation](#lecture-08-xilinx-vivado-installation)
- [Lecture 09: VHDL Design Structure](#lecture-09-vhdl-design-structure)
- [Lecture 10: VHDL Library](#lecture-10-vhdl-library)
- [Lecture 11: VHDL Entity](#lecture-11-vhdl-entity)
- [Lecture 12: VHDL Architecture](#lecture-12-vhdl-architecture)
- [Lecture 13: VHDL Design Units](#lecture-13-vhdl-design-units)
- [Lecture 14: Configuration Declaration in VHDL](#lecture-14-configuration-declaration-in-vhdl)
- [Lecture 15: Package Declaration and Body in VHDL](#lecture-15-package-declaration-and-body-in-vhdl)
- [Lecture 16: Data Objects in VHDL](#lecture-16-data-objects-in-vhdl)
- [Lecture 17: Scalar Data Types in VHDL (Part 1)](#lecture-17-scalar-data-types-in-vhdl-part-1)
- [Lecture 18: Scalar Data Types in VHDL (Part 2)](#lecture-18-scalar-data-types-in-vhdl-part-2)
- [Lecture 19: Composite Data Types in VHDL](#lecture-19-composite-data-types-in-vhdl)
- [Lecture 20: Identifier Naming Rules in VHDL](#lecture-20-identifier-naming-rules-in-vhdl)
- [Lecture 21: Arithmetic Operators in VHDL](#lecture-21-arithmetic-operators-in-vhdl)
- [Lecture 22: Logical Operators in VHDL](#lecture-22-logical-operators-in-vhdl)
- [Lecture 23: Relational Operators in VHDL](#lecture-23-relational-operators-in-vhdl)
- [Lecture 24: Shift Operators in VHDL](#lecture-24-shift-operators-in-vhdl)
- [Lecture 25: Concatenation and Miscellaneous Operators in VHDL](#lecture-25-concatenation-and-miscellaneous-operators-in-vhdl)
- [Lecture 26: VHDL Statements](#lecture-26-vhdl-statements)
- [Lecture 27: Behavioral Modeling in VHDL](#lecture-27-behavioral-modeling-in-vhdl)
- [Lecture 28: Structural Modeling in VHDL](#lecture-28-structural-modeling-in-vhdl)
- [Lecture 29: Dataflow Modeling in VHDL](#lecture-29-dataflow-modeling-in-vhdl)
- [Lecture 30: VHDL Programming – Quiz 1](#lecture-30-vhdl-programming--quiz-1)
- [Lecture 31: First VHDL Code in Vivado](#lecture-31-first-vhdl-code-in-vivado)
- [Lecture 32: Logic Gates using VHDL](#lecture-32-logic-gates-using-vhdl)
- [Lecture 33: Half Adder using Behavioral Modeling in VHDL](#lecture-33-half-adder-using-behavioral-modeling-in-vhdl)
- [Lecture 34: Half Adder using Structural Modeling in VHDL](#lecture-34-half-adder-using-structural-modeling-in-vhdl)
- [Lecture 35: Half Adder using Dataflow Modeling in VHDL](#lecture-35-half-adder-using-dataflow-modeling-in-vhdl)
- [Lecture 36: Full Adder using VHDL](#lecture-36-full-adder-using-vhdl)
- [Lecture 37: Half Subtractor using VHDL](#lecture-37-half-subtractor-using-vhdl)
- [Lecture 38: Full Subtractor using VHDL](#lecture-38-full-subtractor-using-vhdl)
- [Lecture 39: Ripple Carry Adder using VHDL](#lecture-39-ripple-carry-adder-using-vhdl)
- [Lecture 40: Carry Look-Ahead Adder using VHDL (Part 1)](#lecture-40-carry-look-ahead-adder-using-vhdl-part-1)
- [Lecture 41: Carry Look-Ahead Adder using VHDL (Part 2)](#lecture-41-carry-look-ahead-adder-using-vhdl-part-2)
- [Lecture 42: 2x1 Multiplexer using VHDL](#lecture-42-2x1-multiplexer-using-vhdl)
- [Lecture 43: 4x1 Multiplexer using VHDL](#lecture-43-4x1-multiplexer-using-vhdl)
- [Lecture 44: 1x2 Demultiplexer using VHDL](#lecture-44-1x2-demultiplexer-using-vhdl)
- [Lecture 45: 1x4 Demultiplexer using VHDL](#lecture-45-1x4-demultiplexer-using-vhdl)
- [Lecture 46: 4x2 Encoder using VHDL](#lecture-46-4x2-encoder-using-vhdl)
- [Lecture 47: 2x4 Decoder using VHDL](#lecture-47-2x4-decoder-using-vhdl)
- [Lecture 48: Priority Encoder using VHDL](#lecture-48-priority-encoder-using-vhdl)

---

# VHDL Programming Study Notes (Part 1: Lectures 01–12)

---

## Lecture 01: VHDL Programming – Course Announcement
- **Video:** https://www.youtube.com/watch?v=SSvPSQJrO7s
- **Overview:** An introduction to the Neso Academy VHDL Programming course (part of the VLSI design series) taught by Vivek Sharma, explaining how VHDL bridges the gap between conceptual ideas and physical digital hardware.
- **Key Points & Concepts:**
  - **Role of VHDL in Hardware Design:** Before physical circuits or hardware exist, digital systems begin as designs described using a hardware description language (HDL) like VHDL. Understanding VHDL is a crucial foundation for entering core electronics, digital design, or VLSI.
  - **Hardware Description vs. Software Programming:** Unlike writing software programs that execute instructions on a processor, VHDL allows you to represent and design actual digital circuits using code.
  - **Course Roadmap:**
    - **Foundations:** VHDL basics, design structure, data types, operators, and modeling approaches.
    - **Circuit Design:** Designing combinational circuits, sequential circuits, and finite state machines (FSMs) used in real digital systems.
    - **Verification:** Writing test benches and running simulations to properly verify and validate designs.
  - **Learning Mindset:** Focus on building a strong foundation step by step so that by the end of the course, you can think like a hardware designer.

---

## Lecture 02: Introduction to VHDL Programming
- **Video:** https://www.youtube.com/watch?v=zX8GjjKyJ2A
- **Overview:** Covers the motivation behind VHDL, the basic VHDL design flow using a half adder example, the complete 9-chapter course syllabus, and the target audience and highlights.
- **Key Points & Concepts:**
  - **What VHDL Stands For:** **V**ery **H**igh-**S**peed **I**ntegrated **C**ircuit **H**ardware **D**escription **L**anguage—a primary language for digital system design, FPGA development, and VLSI design.
  - **Need for VHDL (Limitations of Schematic Design):**
    - Previously, engineers drew manual schematic diagrams with logic gates, comparators, and registers.
    - As circuits grew to thousands or millions of gates (e.g., microprocessors or communication systems), manual schematics became extremely hard to manage, debug, and modify.
    - VHDL solves this by describing circuit behavior and structure in code, which can be simulated, tested, and implemented in hardware.
  - **Basic VHDL Design Flow (Half Adder Example):**
    1. **VHDL Coding:** Write code representing the circuit logic (e.g., XOR and AND gates for a half adder) as a blueprint for the hardware.
    2. **Simulation:** Apply input signals to observe outputs and verify correctness; debug and modify the code if results do not match expectations.
    3. **Hardware Implementation:** Convert the verified VHDL code into actual hardware configuration.
  - **Why VHDL Is Essential:**
    - Enables **pre-hardware simulation**, saving time and cost before manufacturing or programming hardware.
    - Targets reprogrammable devices like **FPGAs** (Field Programmable Gate Arrays) and **CPLDs** (Complex Programmable Logic Devices), allowing multiple designs to be tested on the same hardware without fabricating a new chip.
  - **Course Syllabus (9 Chapters):**
    1. Introduction to VHDL (basics, history, VHDL vs. Verilog vs. C)
    2. Structure of VHDL Programming (entity, architecture, libraries, packages)
    3. Data Types and Objects (standard logic, integer, bit vector; signals, variables, constants)
    4. Operators and Statements (arithmetic, logical, relational operators; program statements)
    5. Modeling Styles (behavioral, dataflow, structural)
    6. Combinational Circuits (multiplexers, encoders, decoders, adders, subtractors)
    7. Sequential Circuits (flip-flops, latches, counters)
    8. Finite State Machines (FSMs for control units, communication protocols, embedded systems)
    9. Test Benches (design verification before hardware implementation)
  - **Target Audience & Highlights:** Designed for university students, HDL beginners (with basic digital electronics knowledge), and aspiring VLSI/FPGA/embedded engineers. Highlights include short topic-wise lectures, intuitive explanations, exam-oriented concepts, and supplementary examples, quizzes, and notes.

---

## Lecture 03: VHDL Fundamentals
- **Video:** https://www.youtube.com/watch?v=_eRk4Ziev7Y
- **Overview:** Explains the core nature of VHDL—including abstraction levels, hierarchical design, why VHDL is considered a hybrid language, and its key engineering capabilities.
- **Key Points & Concepts:**
  - **Levels of Abstraction:** VHDL supports designing systems from high-level functionality down to gate-level implementation:
    - **High-Level:** Describes *what* the system should do rather than *how* it is built (e.g., `sum <= A + B`, focusing on addition functionality).
    - **Low-Level (Gate-Level):** Describes full implementation details using interconnected logic gates (e.g., building an adder from AND, OR, and XOR gates).
  - **Scale Flexibility:** Works across all circuit sizes—from simple logic gates (AND gate), to medium modules (adders, multiplexers, comparators), up to complete digital systems (processors).
  - **Hierarchical Design:** Breaks complex systems down into smaller, manageable components (analogous to building individual rooms before assembling a house). Each component can be designed separately and then connected together.
  - **VHDL as a Hybrid Language:** Combines five language paradigms in a single framework:
    1. **Sequential Language:** Executes step-by-step processes one line after another (input → process → output).
    2. **Concurrent Language:** Models parallel hardware behavior where multiple operations (e.g., adder, subtractor, comparator) execute simultaneously.
    3. **Netlist Language:** Describes how components/gates are wired and interconnected, similar to a circuit schematic.
    4. **Timing Specification:** Models propagation delays and timing constraints since real hardware is time-dependent.
    5. **Waveform Generation Language:** Defines input/output stimuli to generate simulation waveforms for verification.
  - **Key Capabilities of VHDL:**
    - **Communication Medium:** Acts as a bridge between chip designers, chip vendors, and **EDA** (Electronic Design Automation) tools such as Xilinx Vivado, Intel Quartus Prime, GTKWave, and ModelSim.
    - **Flexible Design Methodologies:** Supports **top-down** (big idea broken into smaller parts), **bottom-up** (small components built first and combined), and **mixed** design approaches.
    - **Technology Independence & Portability:** Designs are reusable and portable across platforms, including **FPGAs** (complex, high-power applications), **CPLDs** (simpler, low-power applications), and **ASICs** (Application-Specific Integrated Circuits, e.g., Bitmain Antminer for Bitcoin mining).

---

## Lecture 04: History of VHDL
- **Video:** https://www.youtube.com/watch?v=akBRq6xAG3s
- **Overview:** Traces the origin of VHDL from the US Department of Defense's VHSIC program in the 1980s through its IEEE standardization and key language extensions.
- **Key Points & Concepts:**
  - **Motivation (Early 1980s):** The US Department of Defense (DoD) launched the **VHSIC** (Very High-Speed Integrated Circuit) program to build high-speed, complex ICs. However, different companies used incompatible proprietary HDLs, leading to:
    - Limited portability between organizations
    - Poor design reusability
    - Complex, inconsistent documentation
  - **Initial Development (1983–1985):**
    - In **1983**, the DoD awarded contracts to **IBM**, **Texas Instruments**, and **Intermetrics** to develop a unified standard HDL.
    - The first publicly available version, **VHDL 7.2**, was released in **1985**.
  - **IEEE Standardization (1986–1988):**
    - In **1986**, VHDL was transferred to the **IEEE** (Institute of Electrical and Electronics Engineers) for formal standardization.
    - In **1987**, it was officially standardized as **IEEE 1076-1987**.
    - In **1988**, the DoD mandated that all ASIC suppliers deliver VHDL descriptions (at both structural and behavioral levels) along with VHDL test benches, driving rapid industry adoption.
  - **Evolution & Key Standards:**
    - **IEEE 1076-1993:** Updated the original standard with improved tool support and language features, forming the foundation of modern VHDL.
    - **IEEE 1164:** Solved early VHDL's lack of standardized multi-value logic types by introducing `std_logic` with **9 logical values** (such as logic `0`, logic `1`, high impedance `Z`, unknown `X`, uninitialized `U`, etc.). This is the most widely used standard in VHDL.
    - **IEEE 1076.3 (Numeric Standard):** Adds `signed` and `unsigned` arithmetic types, arithmetic operations, and type conversion functions, primarily used for synthesis and hardware design.

---

## Lecture 05: Digital Design Flow
- **Video:** https://www.youtube.com/watch?v=VKwkV4oaGZE
- **Overview:** Walks through the 8-step digital (ASIC/VLSI) design flow from initial idea to physical hardware, and groups them into three overarching design levels.
- **Key Points & Concepts:**
  - **The 8 Steps of Digital Design Flow:**
    1. **Design Specifications:** Acts as the project blueprint, defining system goals, inputs/outputs (e.g., `A`, `B` inputs and `sum`, `carry` outputs for an adder), speed requirements, power budget, and area constraints (smaller chip size lowers cost and increases efficiency).
    2. **Architecture Design:** Partitions the system into smaller functional modules:
       - **Data Path:** Contains computational and storage elements such as ALUs, multiplexers, and registers.
       - **Control Unit:** Acts as the brain controlling data flow.
       - **Memory Blocks:** Store data and intermediate/final results.
    3. **HDL Coding:** Writes VHDL (or another HDL) code to describe the behavior or structure of the circuit.
    4. **Simulation & Verification:** Applies test inputs and checks outputs to verify correctness. Errors loop back to HDL coding for debugging and modification.
    5. **Synthesis:** Converts verified VHDL code into a **gate-level netlist** (connections of logic gates, flip-flops, etc.) and **maps** those logic elements onto target hardware cells.
    6. **Physical Design:**
       - **Placement:** Arranges logic cells on the chip to minimize area, power, and wire length.
       - **Routing:** Creates electrical wire connections between placed cells.
       - **Clock & Power Design:** Distributes the clock signal for synchronous operation and supplies proper voltage to all components.
    7. **Timing Verification:** Verifies and optimizes circuit speed against timing constraints:
       - **Setup Time:** Data must arrive and remain stable *before* the clock edge.
       - **Hold Time:** Data must remain stable *after* the clock edge to avoid errors.
       - **Propagation Delay:** Time taken for the output to reflect a change in input.
       - Failing timing checks requires looping back to optimize physical design.
    8. **Hardware Implementation:** Final step after passing all checks—programming the bitstream onto an **FPGA** or sending the layout for **ASIC** manufacturing.
  - **Three Design Levels:**
    - **High-Level (Functional Design):** Design Specifications + Architecture Design (describes external behavior and overall functionality).
    - **Logic-Level (Structural Design):** HDL Coding + Simulation & Verification + Synthesis (describes how the system is constructed using logic gates).
    - **Physical-Level (Physical Design):** Physical Design + Timing Verification + Hardware Implementation (turns the netlist into a physical hardware device).

---

## Lecture 06: VHDL vs. C vs. Verilog
- **Video:** https://www.youtube.com/watch?v=zxP-KWmGstg
- **Overview:** Compares VHDL against a software language (C) and a competing hardware description language (Verilog) across purpose, execution model, syntax, typing, abstraction, and industry usage.
- **Key Points & Concepts:**
  - **VHDL vs. C Programming:**
    - **Purpose:** VHDL describes digital hardware circuits and systems (like schematics), whereas C develops software algorithms and instructions executed by a CPU.
    - **Execution Style:** VHDL executes statements **concurrently** (in parallel, matching real hardware) while also supporting sequential blocks; C executes statements **sequentially** line by line.
    - **Syntax & Verbosity:** VHDL uses **verbose**, Ada/Pascal-like syntax requiring explicit declarations (libraries, entities, architectures) for clarity and safety. C uses **concise**, structured syntax (created by Dennis Ritchie at Bell Labs) optimized for writing efficiency.
    - **Timing & Output:** VHDL explicitly models time and propagation delays and **synthesizes into a hardware netlist**; C has no direct hardware timing model and **compiles into machine code**.
  - **VHDL vs. Verilog:**
    - **Origins:** VHDL was created in the 1980s by the US DoD; Verilog was developed around the same time by Gateway Design Automation for simulation ease.
    - **Typing & Syntax:** VHDL is Ada/Pascal-based and **strongly typed** (e.g., you cannot add an integer and a bit vector without explicit conversion—preferring compile-time errors over costly silicon bugs). Verilog is C-like and **weakly typed** (more relaxed, e.g., allowing mismatched vector widths, which can hide bugs).
    - **Case Sensitivity:** VHDL is **case-insensitive** for identifiers and keywords (`MySignal` and `mysignal` are identical, except inside character/string literals like `'X'` vs. `'x'` or `"Data"` vs. `"data"`). Verilog is **case-sensitive**.
    - **Abstraction & Documentation:** VHDL favors **high-level/system-level abstraction**, emphasizes documentation, and is suited for long-term maintainability. Verilog is closer to hardware, favors **low-level/gate-level** modeling, and focuses on simulation and synthesis without heavy documentation.
    - **Data Types:** VHDL has rich built-in types (scalar, composite arrays, custom enumerated types for FSMs); Verilog has a smaller set of built-in types (mainly `wire` nets and `reg` storage).
    - **Industry Usage:** VHDL is widely used in Europe, aerospace, defense, and medical industries; Verilog is widely used in the US for ASIC and FPGA design.
    - **Code Structure Comparison (NOT Gate):** VHDL requires `library`/`use` clauses, `entity` (ports), and `architecture` (logic), whereas Verilog uses a single `module` declaration with `input`/`output` and an `assign` statement.

---

## Lecture 07: EDA Tools for VHDL
- **Video:** https://www.youtube.com/watch?v=9m9MLd3ugcg
- **Overview:** Defines Electronic Design Automation (EDA) tools and classifies them according to the stages of the digital design process, concluding with why Xilinx Vivado is chosen for the course.
- **Key Points & Concepts:**
  - **What Are EDA Tools?** Specialized software, hardware, and services that help engineers design, simulate, verify, and build electronic systems efficiently (spanning analog, digital, PCB, and VLSI design).
  - **Types of EDA Tools by Design Stage:**
    1. **Design Entry Tools:** Used to create designs via VHDL, Verilog, or schematic capture (e.g., **Xilinx Vivado**, **Intel Quartus Prime**).
    2. **Simulation Tools:** Used to test circuits before hardware implementation by applying inputs, observing outputs, and catching early bugs (e.g., **ModelSim**, **Xilinx Vivado**, **Intel Quartus Prime**).
    3. **Synthesis Tools:** Convert HDL code into a gate-level netlist (logic gates and flip-flops) (e.g., **Xilinx Vivado**, **Intel Quartus Prime**).
    4. **Implementation Tools:** Perform physical realization—**placement** (arranging logic cells for optimal area/power) and **routing** (connecting cells electrically)—to map the design onto FPGA or ASIC hardware (e.g., **Xilinx Vivado**, **Intel Quartus Prime**).
    5. **Verification Tools:** Ensure the design is both **functionally correct** (matches specifications) and **timely correct** (meets timing constraints and propagation delays) (supported by Vivado, Quartus Prime, and ModelSim).
  - **Tool Selection for the Course:** **Xilinx Vivado** is selected because it supports the complete end-to-end digital design flow (entry, simulation, synthesis, implementation, verification), is widely used in academia and industry, and offers a free edition.

---

## Lecture 08: Xilinx Vivado Installation
- **Video:** https://www.youtube.com/watch?v=BbryIz49Fyo
- **Overview:** A step-by-step walkthrough for downloading, installing, and licensing AMD/Xilinx Vivado ML Standard (2025.2) on Windows.
- **Key Points & Concepts:**
  - **Downloading the Installer:**
    - Visit the official AMD website (`Products → Software Tools & Applications → Adaptive SoC & FPGA Tools → Vivado` or search "Vivado download").
    - Select version **2025.2** for Windows (Linux link is also available), sign in with an AMD account, complete name/address/institution verification, and download the `.exe` installer.
  - **Running the AMD Unified Installer:**
    - Run the downloaded `.exe` as Administrator and sign in with your AMD credentials.
    - Select **Vivado** as the product and **Vivado ML Standard** (the free edition sufficient for educational use).
  - **Device Selection & Disk Space:**
    - Select **7 Series → Artix-7 FPGAs** (required for the **Basys 3** board used in this course). Selecting extra device families significantly increases installation size and time.
    - Accept all license agreements and choose an installation directory with sufficient free space (approx. **17 GB** download, **62.87 GB** disk space required; installation takes ~30–60 minutes).
  - **Post-Installation & Licensing:**
    - Complete the **WinPcap** setup prompt at the end of installation.
    - Open **Vivado License Manager**, click **Connect Now**, sign in to AMD, verify details, select **Vivado Design Suite**, and generate a **Node-Locked License** (`xilinx.lic` sent via email).
    - In License Manager, go to **Load License → Copy License** and select `xilinx.lic`.
  - **Launching Vivado:** Open Vivado from the desktop or Start menu to reach the Vivado Start Page containing **Quick Start** (to create new projects), **Tasks**, and **Learning Center**.

---

## Lecture 09: VHDL Design Structure
- **Video:** https://www.youtube.com/watch?v=bIv5Ww4S8dQ
- **Overview:** Introduces the standardized three-part organization of a VHDL program—Library, Entity, and Architecture—using an AND gate and a machine-building analogy.
- **Key Points & Concepts:**
  - **Why Fixed Structure Matters:** Separating a VHDL design into distinct sections keeps the code clear, modular, and easy to maintain.
  - **Three Main Components of a VHDL Design:**
    1. **Library:** A collection of precompiled design units (packages, functions, constants, and data types) that enables code reuse. Like gathering tools and materials before building a machine, libraries provide ready-to-use resources (e.g., `std_logic`) so the compiler knows what data types and functions are available.
    2. **Entity:** Defines the external interface—the input and output ports—without any internal logic. It specifies *what* the system does from the outside, not *how* it is built.
    3. **Architecture:** Defines the internal working and logic implementation of the system. It specifies *how* the circuit operates internally.
  - **Complete VHDL Design Structure Example (AND Gate):**
    ```vhdl
    -- 1. Library Declaration
    library IEEE;
    use IEEE.std_logic_1164.all;

    -- 2. Entity Declaration (External Interface)
    entity AND_gate is
        port (
            A, B : in  std_logic;
            Y    : out std_logic
        );
    end AND_gate;

    -- 3. Architecture Body (Internal Logic)
    architecture and_arc of AND_gate is
    begin
        Y <= A and B;
    end and_arc;
    ```

---

## Lecture 10: VHDL Library
- **Video:** https://www.youtube.com/watch?v=y7ipvptBiZA
- **Overview:** Explains how VHDL libraries and packages work, their syntax (`library` and `use` clauses), and the four major types of VHDL libraries.
- **Key Points & Concepts:**
  - **Library vs. Package Analogy:** A **library** is like a bookshelf that stores entities, architectures, and packages; a **package** is like a specific book on that shelf grouping reusable data types, constants, and functions.
  - **Library Syntax:**
    - `library` tells the compiler *where* to look (which library).
    - `use` tells the compiler *what* package to import from that library.
    - `.all` imports everything inside the specified package.
    ```vhdl
    library IEEE;
    use IEEE.std_logic_1164.all;
    ```
  - **Four Types of VHDL Libraries:**
    1. **`IEEE` Library (Predefined Standard):** The most widely used library, containing standardized logic and arithmetic packages:
       - `IEEE.std_logic_1164.all`: Defines `std_logic` and `std_logic_vector` with 9 logical values (`0`, `1`, `Z` high impedance, `U` uninitialized, `X` unknown, weak values, etc.).
       - `IEEE.numeric_std.all`: Supports arithmetic operations (`+`, `-`, `*`, `/`) on `signed` (positive and negative) and `unsigned` (non-negative) vectors.
       - `IEEE.math_real.all`: Provides real-number constants (`pi`, `epsilon`) and functions (`sqrt`, `log`).
       ```vhdl
       library IEEE;
       use IEEE.std_logic_1164.all;
       use IEEE.numeric_std.all;
       use IEEE.math_real.all;
       ```
    2. **`std` (Standard) Library (Predefined Core):** Automatically available in every VHDL design without explicit declaration. Contains:
       - `std.standard.all`: Fundamental types (`bit`, `bit_vector`, `integer`, `real`, `character`, `string`). Note that `bit` only supports `0` and `1` (unlike `std_logic` from IEEE, which supports `Z`, `X`, `U`, etc.).
       - `std.textio.all`: File read/write operations.
       ```vhdl
       -- Implicitly included by default, but can be written explicitly:
       library std;
       use std.standard.all;
       use std.textio.all;
       ```
    3. **`work` Library (Default Current Design Library):** A symbolic reference pointing to your current working directory/project where compiled entities and architectures are stored by default. You do not need to declare it unless referencing previously compiled components from another location in your project:
       ```vhdl
       library work;
       use work.my_component_pkg.all;
       ```
    4. **User-Defined Library:** Custom libraries created to organize large projects. In ModelSim, you create and compile into a custom library using CLI commands, then reference it in VHDL:
       ```tcl
       # ModelSim commands to create a library and compile a package into it
       vlib mylib
       vcom -work mylib mytypes_package.vhd
       ```
       ```vhdl
       -- Using the user-defined library in VHDL
       library mylib;
       use mylib.mytypes_package.all;
       ```

---

## Lecture 11: VHDL Entity
- **Video:** https://www.youtube.com/watch?v=O-qX0SIoopo
- **Overview:** Details the purpose of the VHDL entity as a black-box interface, breaks down its syntax line by line, and explains how one entity can be associated with multiple architectures.
- **Key Points & Concepts:**
  - **Entity as a Black Box:** An entity defines only the **external specification** (input and output ports) of a circuit—never its internal logic or circuitry. It tells you what goes in and what comes out, just like the outer casing of a device.
  - **Entity Syntax Breakdown (AND Gate Example):**
    ```vhdl
    entity AND_gate is
        port (
            A, B : in  std_logic;
            Y    : out std_logic
        );
    end AND_gate;
    ```
    - **`entity <name> is`:** Declares the start of the entity and names the design (`AND_gate` here; flexible, subject to identifier naming rules). `is` introduces the entity body.
    - **`port ( ... );`:** Declares all external input/output pins inside parentheses.
    - **Identifiers (`A`, `B`, `Y`):** Names given to signals/ports (same-direction ports of the same type can be comma-separated, like `A, B`).
    - **Colon (`:`):** Separates port identifiers from their direction and data type.
    - **Port Directions (`in`, `out`):** Reserved keywords specifying signal flow—`in` for signals entering the system (`A`, `B`) and `out` for signals leaving the system (`Y`).
    - **Data Type (`std_logic`):** From the IEEE library (`std_logic_1164`), allowing signals to take 9 logic states (`0`, `1`, `Z`, `U`, `X`, etc.).
    - **Semicolon (`;`):** Terminates statements (note: the last port declaration before the closing `)` does not have a trailing semicolon inside the parentheses).
    - **`end <name>;`:** Closes the entity declaration.
  - **One Entity, Multiple Architectures:**
    - A single entity (same inputs and outputs) can have multiple different architectures (e.g., `A1`, `A2`, `A3`) representing different internal implementations.
    - *Analogy:* A door lock entity (allow/deny access) can be implemented using a key lock, a password keypad, or a fingerprint sensor.
    - In practice, only one architecture is bound and simulated/synthesized at a time, though you can switch between them to test different implementations.

---

## Lecture 12: VHDL Architecture
- **Video:** https://www.youtube.com/watch?v=g93GncWtJLY
- **Overview:** Explains how the VHDL architecture defines the internal logic of an entity, introduces the three modeling styles inside an architecture, and breaks down architecture syntax.
- **Key Points & Concepts:**
  - **Purpose of Architecture:** If the entity is the black box, the architecture is what lies *inside* the black box—it contains the actual circuit and internal logic implementation.
  - **Three Ways to Define Logic Inside an Architecture:**
    1. **Structural Representation:** Uses a set of interconnected components or logic gates (similar to a circuit schematic).
    2. **Dataflow Representation:** Uses **concurrent assignment statements** that execute in parallel, describing how data flows from inputs to outputs simultaneously.
    3. **Behavioral Representation:** Uses **sequential statements** (e.g., `if-else` conditions inside processes) describing step-by-step circuit behavior.
    - An architecture can use any one of these three styles or a combination of them.
  - **Architecture Syntax Breakdown (AND Gate Example):**
    ```vhdl
    architecture and_arc of AND_gate is
    begin
        Y <= A and B;
    end and_arc;
    ```
    - **`architecture <arch_name> of <entity_name> is`:** Declares the architecture name (`and_arc`) and binds it to its corresponding entity (`AND_gate`) using the `of` keyword. The entity name must match the declared entity exactly to avoid errors. `is` introduces the declarative part before `begin`.
    - **`begin`:** Marks the start of the executable logic/statements section.
    - **`Y <= A and B;`:** The logic statement:
      - `<=` is the **signal assignment operator**, which assigns the value on the right-hand side (`A and B`) to the signal on the left-hand side (`Y`).
      - `and` is a reserved VHDL logical operator representing an AND gate.
      - `;` terminates the statement.
    - **`end <arch_name>;`:** Closes the architecture block.

---

# VHDL Study Notes — Part 2 (Lectures 13–24)

---

## Lecture 13: VHDL Design Units
- **Video:** https://www.youtube.com/watch?v=cOge-BXtfxs
- **Overview:** Introduces VHDL design units—the independent, reusable building blocks of a VHDL program that can be compiled separately and stored in a library.
- **Key Points & Concepts:**
  - **Design Units:** A VHDL program organizes a digital system into smaller, manageable, independent blocks called design units. Each design unit can be compiled independently and saved in a library.
  - **Five Types of Design Units:**
    1. **Entity Declaration:** Defines the external interface (input and output ports) of the system—acts like a black box without specifying internal logic.
    2. **Architecture Body:** Describes the internal structure and actual circuit/logic implementation of an entity ("what is inside the black box").
    3. **Configuration Declaration:** Selects which architecture to bind to an entity when an entity has multiple architectures.
    4. **Package Declaration:** Declares common, reusable items (data types, constants, functions, procedures) so code does not have to be rewritten across multiple files. It specifies *what* is available to use, without defining internal logic.
    5. **Package Body:** Defines the actual implementation (working logic) of the subprograms (functions and procedures) declared in the package declaration.
  - **Functions vs. Procedures:**
    - **Function:** Takes one or more input parameters, performs a calculation, and returns a single output value.
    - **Procedure:** Performs multiple operations (such as updating signals or variables) and can produce multiple outputs.
  - **Package vs. Entity/Architecture Analogy:** A package declaration is analogous to an entity (declares what is available), and a package body is analogous to an architecture (defines how it works). However, packages are used for code reusability rather than directly defining hardware.

---

## Lecture 14: Configuration Declaration in VHDL
- **Video:** https://www.youtube.com/watch?v=1zVPwuHEsNU
- **Overview:** Explains how a configuration declaration binds a specific architecture to an entity when multiple architectures exist for that entity.
- **Key Points & Concepts:**
  - **Purpose of Configuration:** An entity can have multiple architectures describing the same system in different ways (e.g., `dataflow` vs. `behavioral`). A configuration declaration explicitly selects and binds one architecture to the entity.
  - **Default Behavior (No Configuration):** If no configuration declaration is provided, the VHDL compiler automatically selects the **last compiled architecture**.
  - **Syntax & Example (2-Input AND Gate):**
    ```vhdl
    -- Entity Declaration
    entity and_gate is
        port (
            A, B : in  bit;
            Y    : out bit
        );
    end and_gate;

    -- Architecture 1: Dataflow (concurrent statement)
    architecture dataflow of and_gate is
    begin
        Y <= A and B;
    end dataflow;

    -- Architecture 2: Behavioral (sequential process)
    architecture behavioral of and_gate is
    begin
        process(A, B)
        begin
            if A = '1' and B = '1' then
                Y <= '1';
            else
                Y <= '0';
            end if;
        end process;
    end behavioral;

    -- Configuration Declaration: selects 'dataflow' for 'and_gate'
    configuration cfg_and of and_gate is
        for dataflow
        end for;
    end cfg_and;
    ```
  - **Key Keywords:** `configuration` names the configuration (`cfg_and`), `of` specifies the target entity (`and_gate`), `is` begins the configuration body, `for ... end for` selects the architecture (`dataflow`), and `end <config_name>` closes the declaration.

---

## Lecture 15: Package Declaration and Body in VHDL
- **Video:** https://www.youtube.com/watch?v=8c7kAj-VZhs
- **Overview:** Covers how to organize and reuse common constants, data types, and functions across multiple VHDL designs using package declarations and package bodies.
- **Key Points & Concepts:**
  - **Package Declaration:** Stores reusable declarations (data types, constants, functions, procedures) in one central place to avoid code duplication. It only declares *what* is available, not the internal logic of subprograms.
  - **Package Body:** Provides the actual implementation for functions and procedures declared in the corresponding package declaration. Its name **must match** the package declaration name to avoid compiler errors. Constants already assigned a value in the package declaration do not require implementation in the package body.
  - **Syntax & Example:**
    ```vhdl
    -- Package Declaration
    package my_package is
        constant width : integer := 8;
        function add(A, B : integer) return integer;
    end my_package;

    -- Package Body
    package body my_package is
        function add(A, B : integer) return integer is
        begin
            return A + B;
        end add;
    end my_package;
    ```
  - **Key Operators & Keywords:** `constant` defines an unchangeable value; `:=` assigns an initial value immediately; `function ... return <type>` declares the function signature; `package body ... is` starts the implementation block.

---

## Lecture 16: Data Objects in VHDL
- **Video:** https://www.youtube.com/watch?v=QSf1XosyNjY
- **Overview:** Introduces VHDL data objects—named items that store values of a specific data type—focusing on `signal`, `variable`, `constant`, and `file`.
- **Key Points & Concepts:**
  - **Data Objects:** Named containers used to store and handle data values of a specific data type in a VHDL design.
  - **1. Signal (`signal`):**
    - Represents a physical hardware wire or connection carrying a definite logic/voltage value at any given time.
    - Updates occur after a **delta delay** (infinitely small simulation time), not immediately.
    - Used for communication between concurrent (parallel) processes.
    - Declared in an `entity`, `architecture`, or `package`. Assigned using the signal assignment operator `<=`.
    ```vhdl
    signal A     : bit;
    signal data  : bit_vector(7 downto 0);
    signal delay : time := 10 ns;

    -- Signal assignment (updates after delta delay)
    A <= '1';
    ```
  - **2. Variable (`variable`):**
    - Used for temporary storage inside a `process` or subprogram (`function` / `procedure`); does not represent physical hardware.
    - Holds one value at a time and updates **immediately** (making variables faster than signals in sequential execution).
    - Assigned using the variable assignment operator `:=`. Writing `A := A + 1;` twice in a process increments `A` by `2` immediately.
    ```vhdl
    variable A     : integer;
    variable count : integer := 0;

    -- Variable assignment (updates immediately)
    A := A + 1;
    ```
  - **3. Constant (`constant`):**
    - Stores a fixed value defined once that cannot be modified later (used for parameters such as width, size, or limits).
    ```vhdl
    constant width : integer := 8;
    ```
  - **4. File (`file`):**
    - Used to read input data from or write output results to external files, primarily in testbenches. (Detailed syntax and usage are covered in the testbench chapter.)
  - **Summary Comparison:** Signals act like physical wires updating after a delta delay; variables act like temporary storage boxes updating immediately; constants hold fixed values that never change.

---

## Lecture 17: Scalar Data Types in VHDL (Part 1)
- **Video:** https://www.youtube.com/watch?v=gtyy7Ga8m7I
- **Overview:** Defines VHDL data types and covers the first six scalar data types: `integer`, `natural`, `boolean`, `real`, `bit`, and physical (`time`).
- **Key Points & Concepts:**
  - **Data Type Definition:** Specifies (1) the set of values a data object can store, and (2) the operations allowed on those values (e.g., arithmetic on `integer`, logical operations on `bit`).
  - **Scalar vs. Composite:** Scalar types hold a single value at a time, whereas composite types hold multiple values. VHDL has 8 main scalar categories.
  - **1. Integer (`integer`):** Whole numbers (no decimals—negative, zero, or positive). 32-bit signed range: `-(2^31 - 1)` to `2^31 - 1` (`-2,147,483,647` to `+2,147,483,647`).
    ```vhdl
    variable A     : integer;
    variable count : integer := 0;
    ```
  - **2. Natural (`natural`):** A subtype/subset of `integer` representing non-negative whole numbers (`0` to `2^31 - 1`). Assigning a negative value (e.g., `-22`) causes an error.
    ```vhdl
    variable count : natural;
    variable count : natural := 22;
    ```
  - **3. Boolean (`boolean`):** Represents `true` and `false` values, used for conditions and decision-making.
    ```vhdl
    signal flag : boolean;
    signal flag : boolean := true;
    ```
  - **4. Real (`real`):** Floating-point (decimal) values ranging from `-1.0E38` to `+1.0E38` (`E` denotes exponent $\times 10^{\text{power}}$).
    ```vhdl
    constant pi : real := 3.14159;
    ```
  - **5. Bit (`bit`):** Digital binary signal with two possible values: `'0'` and `'1'`.
    ```vhdl
    signal A : bit;
    signal A : bit := '1';
    ```
  - **6. Physical (`time`):** Represents real-world quantities with units (such as `ns`, `us`, etc.). `time` is used for simulation delays.
    ```vhdl
    signal delay : time := 10 ns;
    -- Inside a process or testbench:
    wait for delay;
    ```

---

## Lecture 18: Scalar Data Types in VHDL (Part 2)
- **Video:** https://www.youtube.com/watch?v=wLAlBNCkfJ4
- **Overview:** Covers the remaining two scalar data types—IEEE 1164 standard logic types (`std_logic`, `std_ulogic`) and user-defined enumerated types.
- **Key Points & Concepts:**
  - **7. Standard Logic Types (IEEE 1164):** Used in real hardware design where `'0'` and `'1'` alone are insufficient (e.g., unknown or disconnected states).
    - **`std_logic` (Resolved Type):** Supports multiple drivers/sources on a single signal and automatically resolves conflicts (e.g., if one driver assigns `'1'` and another assigns `'0'`, `std_logic` resolves to `'X'`).
    - **`std_ulogic` (Unresolved Type):** Allows only a single driver/source; multiple drivers on the same signal generate an error.
    - **9 Distinct Values of Standard Logic:**
      - `'U'` — **Uninitialized:** Default value at simulation start before any assignment.
      - `'X'` — **Forcing Unknown:** Conflict between strong drivers (`'0'` and `'1'`).
      - `'0'` — **Forcing Low:** Strong logic zero.
      - `'1'` — **Forcing High:** Strong logic one.
      - `'Z'` — **High Impedance:** Disconnected / open circuit.
      - `'L'` — **Weak Low:** Weak logic zero (e.g., pulldown through a resistor).
      - `'H'` — **Weak High:** Weak logic one (e.g., pullup through a resistor).
      - `'W'` — **Weak Unknown:** Conflict between weak drivers (`'L'` and `'H'`).
      - `'-'` — **Don't Care:** Either `'0'` or `'1'` is acceptable (helps optimize simulation and logic gates).
    ```vhdl
    signal A : std_logic;
    signal A : std_logic := '1';
    A <= '1';
    ```
  - **8. Enumerated Types:** User-defined custom data types consisting of a set of named values created with the `type` keyword, improving code readability and meaning.
    ```vhdl
    type traffic_light is (red, yellow, green);
    signal light : traffic_light;
    ```

---

## Lecture 19: Composite Data Types in VHDL
- **Video:** https://www.youtube.com/watch?v=Uieo3diaifw
- **Overview:** Introduces composite data types that store collections of values under a single name: arrays (homogeneous elements) and records (heterogeneous elements).
- **Key Points & Concepts:**
  - **Composite Data Types:** Store multiple values simultaneously under a single name. Divided into **Arrays** (all elements share the same data type) and **Records** (fields can have different data types).
  - **1D Arrays:** A sequence of elements of the same type in a single row. `downto` orders indices from MSB (leftmost) to LSB (rightmost).
    ```vhdl
    signal A : bit_vector(3 downto 0);        -- 4-bit binary vector (indices 3, 2, 1, 0)
    signal B : std_logic_vector(7 downto 0);  -- 8-bit standard logic vector
    ```
  - **Array of Arrays:** A composite array where each element is itself an array.
    ```vhdl
    type memory is array (0 to 3) of std_logic_vector(7 downto 0);
    signal RAM : memory;

    RAM(0)    <= "10101010";  -- Assign 8-bit value to RAM(0)
    RAM(0)(2) <= '1';         -- Update bit index 2 of RAM(0) -> "10101110"
    ```
  - **2D Arrays:** Stores elements in rows and columns using two indices.
    ```vhdl
    type matrix is array (0 to 2, 0 to 3) of integer; -- 3 rows, 4 columns
    signal M : matrix;

    M(1, 2) <= 10; -- Assign 10 to row 1, column 2
    M <= (
        (1, 2, 3, 4),
        (5, 6, 7, 8),
        (9, 10, 11, 12)
    );
    ```
  - **Records:** Groups fields of different data types under one name. Fields are accessed using the dot (`.`) operator.
    ```vhdl
    type student is record
        roll_number : integer;
        marks       : integer;
        pass        : boolean;
    end record;

    signal S1 : student;

    S1.roll_number <= 101;
    S1.marks       <= 97;
    S1.pass        <= true;
    ```

---

## Lecture 20: Identifier Naming Rules in VHDL
- **Video:** https://www.youtube.com/watch?v=Ltk2deyb3UM
- **Overview:** Details the six rules governing valid user-defined identifier names (for entities, signals, architectures, variables, etc.) in VHDL.
- **Key Points & Concepts:**
  - **Rule 1 — Allowed Characters:** Identifiers may contain only **letters, numbers, and underscores** (`_`).
    - *Valid:* `data`, `sum2`, `clock_1`
    - *Invalid:* `data-1` (hyphen), `sum$value` (special symbol), `clock 2` (space)
  - **Rule 2 — First Character Must Be a Letter:** Identifiers must start with an alphabet character, not a digit or underscore.
    - *Valid:* `A1`, `data_bus`
    - *Invalid:* `1data`, `_signal`
  - **Rule 3 — Cannot End with an Underscore:** Underscores are allowed inside the name, but never as the last character.
    - *Valid:* `data_1`, `s_um`
    - *Invalid:* `data1_`
  - **Rule 4 — No Consecutive Underscores:** Two underscores in a row (`__`) are not allowed, though multiple separate underscores are fine.
    - *Valid:* `and_val_1`, `s_u_m`
    - *Invalid:* `and__val1`, `sum__` (also violates Rule 3)
  - **Rule 5 — No Reserved Keywords:** VHDL keywords with predefined meanings cannot be used as identifiers.
    - *Valid:* `and_gate`, `my_library`
    - *Invalid:* `entity`, `and`, `variable`, `library`, `architecture`, `signal`, `xor`, `nand`
  - **Rule 6 — Case Insensitivity:** VHDL is not case-sensitive; `clock`, `CLOCK`, and `Clock` all refer to the exact same identifier.

---

## Lecture 21: Arithmetic Operators in VHDL
- **Video:** https://www.youtube.com/watch?v=18KnemKTX-4
- **Overview:** Introduces VHDL operators and operands, then covers all seven arithmetic operators including integer vs. real division and `mod` vs. `rem`.
- **Key Points & Concepts:**
  - **Operators & Operands:** Operators are symbols or keywords that perform operations on data values called operands (e.g., in `2 + 3`, `+` is the operator and `2`, `3` are operands). VHDL has six main operator categories: arithmetic, logical, relational, shift, concatenation, and miscellaneous.
  - **Seven Arithmetic Operators:**
    1. **Addition (`+`):** Adds two or more values (`sum <= A + B;`).
    2. **Subtraction (`-`):** Subtracts the right operand from the left (`diff <= A - B;`).
    3. **Multiplication (`*`):** Multiplies two or more operands (`mul <= A * B * C;`).
    4. **Division (`/`):** Returns the quotient. For `integer` types, fractional parts are truncated (`23 / 5 = 4`); for `real` types, decimals are preserved (`23.0 / 5.0 = 4.6`). Mixing `integer` operands into a `real` target causes a type error.
    5. **Modulus (`mod`):** Remainder after **floor division**; the result always takes the sign of the **divisor** (e.g., `10 mod 3 = 1`, `-10 mod 3 = 2`, because $-12$ is the closest multiple of $3$ smaller than $-10$, and $-10 - (-12) = 2$).
    6. **Remainder (`rem`):** Remainder after **truncated division** (normal division); the result always takes the sign of the **dividend** (e.g., `10 rem 3 = 1`, `-10 rem 3 = -1`).
    7. **Exponent (`**`):** Raises the left operand (base) to the power of the right operand (`exp <= A ** B;`, e.g., `2 ** 3 = 8`).
  - **Example:**
    ```vhdl
    signal A   : integer := 10;
    signal B   : integer := 3;
    signal C   : integer := -10;
    signal res : integer;

    res <= A + B;   -- 13
    res <= A - B;   -- 7
    res <= A * B;   -- 30
    res <= A / B;   -- 3 (integer quotient)
    res <= C mod B; -- 2 (sign matches divisor +3)
    res <= C rem B; -- -1 (sign matches dividend -10)
    res <= 2 ** 3;  -- 8
    ```

---

## Lecture 22: Logical Operators in VHDL
- **Video:** https://www.youtube.com/watch?v=2sInCi0rKHA
- **Overview:** Covers the seven VHDL logical operators (`and`, `or`, `not`, `nand`, `nor`, `xor`, `xnor`) for single bits, booleans, and multi-bit vectors.
- **Key Points & Concepts:**
  - **Logical Operators:** Perform boolean/binary logic operations on `bit`, `std_logic`, `boolean`, or multi-bit vectors (performed **bitwise** across matching bit positions).
  - **Seven Logical Operators:**
    - **`and`:** Returns `'1'` only when all inputs are `'1'`.
    - **`or`:** Returns `'1'` if at least one input is `'1'`.
    - **`not`:** Inverts the input (`'0'` $\rightarrow$ `'1'`, `'1'` $\rightarrow$ `'0'`).
    - **`nand`:** Opposite of `and`; returns `'0'` only when all inputs are `'1'`.
    - **`nor`:** Opposite of `or`; returns `'1'` only when all inputs are `'0'`.
    - **`xor`:** Returns `'1'` when inputs are different (`'0'` and `'1'`, or `'1'` and `'0'`).
    - **`xnor`:** Opposite of `xor`; returns `'1'` when inputs are the same (`'0'` and `'0'`, or `'1'` and `'1'`).
  - **Single-Bit & Vector Examples:**
    ```vhdl
    -- Single-bit operations
    signal A, B, Y : std_logic;
    Y <= A and B;
    Y <= A or B;
    Y <= not A;
    Y <= A nand B;
    Y <= A nor B;
    Y <= A xor B;
    Y <= A xnor B;

    -- Bitwise 4-bit vector operation
    signal V1 : std_logic_vector(3 downto 0) := "1010";
    signal V2 : std_logic_vector(3 downto 0) := "1100";
    signal VY : std_logic_vector(3 downto 0);
    VY <= V1 and V2; -- Result: "1000"
    ```

---

## Lecture 23: Relational Operators in VHDL
- **Video:** https://www.youtube.com/watch?v=jdD73tgM7o4
- **Overview:** Explains the six relational (comparison) operators in VHDL, all of which return a `boolean` (`true` or `false`) result.
- **Key Points & Concepts:**
  - **Relational Operators:** Compare two values or signals and always produce a `boolean` result (`true` if the condition is satisfied, `false` otherwise). Widely used in `if` conditions, loops, and decision-making.
  - **Six Relational Operators:**
    1. **Equal to (`=`):** Checks whether two values are equal.
    2. **Not equal to (`/=`)**: Checks whether two values are different.
    3. **Less than (`<`):** Checks whether the left operand is smaller than the right operand.
    4. **Greater than (`>`):** Checks whether the left operand is larger than the right operand.
    5. **Less than or equal to (`<=`):** Checks whether the left operand is smaller than or equal to the right operand.
    6. **Greater than or equal to (`>=`):** Checks whether the left operand is larger than or equal to the right operand.
  - **Example (with `A = 10`, `B = 10`):**
    ```vhdl
    signal A, B                   : integer := 10;
    signal EQ, NE, LT, GT, LE, GE : boolean;

    EQ <= (A = B);   -- true
    NE <= (A /= B);  -- false
    LT <= (A < B);   -- false
    GT <= (A > B);   -- false
    LE <= (A <= B);  -- true
    GE <= (A >= B);  -- true
    ```

---

## Lecture 24: Shift Operators in VHDL
- **Video:** https://www.youtube.com/watch?v=9XUH7hHqxDI
- **Overview:** Covers the six VHDL shift and rotate operators (`sll`, `srl`, `sla`, `sra`, `rol`, `ror`) used to shift or rotate bits within a vector.
- **Key Points & Concepts:**
  - **Shift Operators:** Move binary bits left or right inside a vector, changing bit positions.
  - **Sign Bit Context:** In signed binary numbers, the MSB indicates the sign (`0` = positive, `1` = negative).
  - **Six Shift Operators:**
    1. **Shift Left Logical (`sll`):** Shifts all bits left; discards leftmost (MSB) bits and fills empty rightmost positions with `'0'` (zero padding).
    2. **Shift Right Logical (`srl`):** Shifts all bits right; discards rightmost (LSB) bits and fills empty leftmost positions with `'0'`.
    3. **Shift Left Arithmetic (`sla`):** Shifts all bits left with zero padding on the right (behaves like `sll`); **does not guarantee sign preservation** (MSB may change).
    4. **Shift Right Arithmetic (`sra`):** Shifts all bits right while **preserving the sign bit** by copying the original MSB repeatedly into the empty leftmost positions.
    5. **Rotate Left (`rol`):** Shifts bits left; bits shifted out from the left re-enter from the right.
    6. **Rotate Right (`ror`):** Shifts bits right; bits shifted out from the right re-enter from the left.
  - **Examples (with `A = "10110110"`):**
    ```vhdl
    signal A : std_logic_vector(7 downto 0) := "10110110";
    signal Y : std_logic_vector(7 downto 0);

    Y <= A sll 1; -- "01101100"
    Y <= A sll 2; -- "11011000"

    Y <= A srl 1; -- "01011011"
    Y <= A srl 2; -- "00101101"

    Y <= A sla 1; -- "01101100" (sign changed from 1 to 0)
    Y <= A sla 2; -- "11011000"

    Y <= A sra 1; -- "11011011" (MSB '1' preserved)
    Y <= A sra 2; -- "11101101" (MSB '1' preserved)

    Y <= A rol 2; -- "11011010"
    Y <= A ror 2; -- "10101101"
    ```

---

# VHDL Study Notes — Part 3 (Lectures 25–36)

## Lecture 25: Concatenation and Miscellaneous Operators in VHDL
- **Video:** https://www.youtube.com/watch?v=TvnGXXQU0K0
- **Overview:** Covers the final two categories of VHDL operators: the concatenation operator (`&`) for merging bits and vectors, and miscellaneous operators (`abs` and `not`) for magnitude calculation and logical inversion.
- **Key Points & Concepts:**
  - **Concatenation Operator (`&`):**
    - Joins multiple single bits, signals, or vectors into a single larger vector.
    - **Merging Vectors:** Joining a 4-bit vector `A` (`3 downto 0`, e.g., `"1011"`) and a 3-bit vector `B` (`2 downto 0`, e.g., `"101"`) produces a 7-bit vector `X` (`6 downto 0`): `X <= A & B;` yields `"1011101"`.
    - **Appending/Prepending Single Bits:** A single bit can be joined at the start (`Y <= '0' & A;` -> `"01011"`, 5-bit `4 downto 0`) or at the end (`Z <= A & '1';` -> `"10111"`, 5-bit `4 downto 0`).
    - **Chaining Multiple Operators:** Multiple `&` operators can merge three or more vectors at once (e.g., 4-bit `A`, 3-bit `B`, and 2-bit `C` into 9-bit `Y` (`8 downto 0`): `Y <= A & B & C;` -> `"101110110"`).
  - **Miscellaneous Operators:**
    - **Absolute Operator (`abs`):** Returns the non-negative magnitude of an integer or expression. Useful for finding the magnitude of the difference between two `integer` signals regardless of which is larger (`Y <= abs(A - B);`), or converting a negative integer (e.g., `-23`) into a positive integer (`23`).
    - **Inversion Operator (`not`):** Performs bitwise logical inversion (0 becomes 1, 1 becomes 0), equivalent to a NOT gate. Works on both a single `STD_LOGIC` bit (`Y <= not value;`) and an entire `STD_LOGIC_VECTOR` (`B <= not A;`, where `"1011"` becomes `"0100"`).

---

## Lecture 26: VHDL Statements
- **Video:** https://www.youtube.com/watch?v=Egqq1fj3S14
- **Overview:** Explains how VHDL statements describe hardware behavior and signal interactions, contrasting parallel concurrent statements with ordered sequential statements.
- **Key Points & Concepts:**
  - **Role of VHDL Statements:** Instructions that define how digital circuits operate and how signals, variables, and hardware components interact.
  - **Concurrent Statements:**
    - Execute simultaneously (in parallel), mirroring real hardware where all components operate at the same time.
    - Statement order does not affect the output behavior—reordering `AND`, `OR`, and `NOT` signal assignments produces the exact same result.
  - **Sequential Statements:**
    - Execute one after another in series (top to bottom), where each statement waits for the previous statement to complete.
    - Must be placed inside a `process` block within the architecture.
    - A `process` block uses a sensitivity list (e.g., `process(A, B)`): whenever any signal in the sensitivity list changes, the statements inside the `process` execute sequentially.
    - Common examples include sequential signal assignments and conditional `if-else` statements.
- **VHDL Implementation:**
  ```vhdl
  -- Concurrent statements (execute in parallel, order does not matter)
  Y1 <= A and B;
  Y2 <= A or B;
  Y3 <= not A;

  -- Sequential statements (execute in order inside a process block)
  process(A, B)
  begin
      if (A > B) then
          Y <= A;
      else
          Y <= B;
      end if;
  end process;
  ```

---

## Lecture 27: Behavioral Modeling in VHDL
- **Video:** https://www.youtube.com/watch?v=ut-9m7c7oXs
- **Overview:** Introduces the Modeling Styles chapter by covering behavioral modeling, which describes *what* a circuit does using sequential statements inside a `process` block rather than internal gate connections.
- **Key Points & Concepts:**
  - **Three VHDL Modeling Styles:** Behavioral modeling, Structural modeling, and Dataflow modeling.
  - **Core Characteristics of Behavioral Modeling:**
    - Describes circuit functionality (input-output behavior) rather than internal wiring or logic gates.
    - Follows a **high level of abstraction**.
    - Uses a `process` block with a sensitivity list and **sequential statements** (`if-elsif-else`, `case`, and loops) for decision-making and repeated operations.
  - **Half Adder Example:** Models the truth table of a half adder (`A`, `B` inputs; `SUM`, `CARRY` outputs) directly inside `process(A, B)` using `if-elsif-else` branches.
  - **Advantages:**
    - Easy to read, understand, and debug.
    - Keeps code simpler for complex circuits such as FSMs (Finite State Machines), controllers, ALUs, and processors.
  - **Disadvantages:**
    - Internal hardware structure (logic gates, wiring, propagation delays, timing configurations) is not directly visible.
    - Large `process` blocks can become difficult to manage.
- **VHDL Implementation:**
  ```vhdl
  architecture Behavioral of half_adder is
  begin
      process(A, B)
      begin
          if (A = '0' and B = '0') then
              SUM <= '0'; CARRY <= '0';
          elsif (A = '0' and B = '1') then
              SUM <= '1'; CARRY <= '0';
          elsif (A = '1' and B = '0') then
              SUM <= '1'; CARRY <= '0';
          else
              SUM <= '0'; CARRY <= '1';
          end if;
      end process;
  end Behavioral;
  ```

---

## Lecture 28: Structural Modeling in VHDL
- **Video:** https://www.youtube.com/watch?v=QHXmgAzNniU
- **Overview:** Covers structural modeling, which describes *how* a circuit is physically constructed by declaring sub-components and wiring them together via instances and port mapping.
- **Key Points & Concepts:**
  - **Core Characteristics of Structural Modeling:**
    - Analogous to a circuit diagram: describes internal components and their interconnections.
    - Follows a **low level of abstraction** (closer to actual hardware).
    - Uses `component` declarations, component **instances** (copies such as `U1`, `U2`), and `port map` statements to connect component ports to top-level entity ports.
  - **Component Reuse & Hierarchy:**
    - Component names declared inside the structural architecture must match the `entity` names of the respective sub-modules (e.g., `xor_gate`, `and_gate`).
    - A single `component` declaration can be instantiated multiple times (e.g., a Full Adder reuses one `xor_gate`, one `and_gate`, and one `or_gate` component declaration across multiple instances).
  - **Advantages:**
    - Clearly displays the hardware structure and interconnections.
    - Simplifies large designs by dividing them into smaller, reusable modules.
    - Well-suited for complex and hierarchical digital systems.
  - **Disadvantages:**
    - Requires significantly more code than behavioral or dataflow modeling.
    - Not suitable for very small circuits without repeating sub-modules.
- **VHDL Implementation:**
  ```vhdl
  -- Sub-component 1: AND gate
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;
  entity and_gate is
      Port (X, Y : in STD_LOGIC; Z : out STD_LOGIC);
  end and_gate;
  architecture Dataflow of and_gate is
  begin
      Z <= X and Y;
  end Dataflow;

  -- Sub-component 2: XOR gate
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;
  entity xor_gate is
      Port (P, Q : in STD_LOGIC; R : out STD_LOGIC);
  end xor_gate;
  architecture Dataflow of xor_gate is
  begin
      R <= P xor Q;
  end Dataflow;

  -- Top-level Structural Half Adder
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;
  entity half_adder is
      Port (A, B : in STD_LOGIC; SUM, CARRY : out STD_LOGIC);
  end half_adder;

  architecture Structural of half_adder is
      component xor_gate
          Port (P, Q : in STD_LOGIC; R : out STD_LOGIC);
      end component;
      component and_gate
          Port (X, Y : in STD_LOGIC; Z : out STD_LOGIC);
      end component;
  begin
      U1: xor_gate port map (A, B, SUM);
      U2: and_gate port map (A, B, CARRY);
  end Structural;
  ```

---

## Lecture 29: Dataflow Modeling in VHDL
- **Video:** https://www.youtube.com/watch?v=MujCURKdEpY
- **Overview:** Introduces dataflow modeling, which describes how data flows from inputs to outputs using Boolean equations and concurrent signal assignments, and demonstrates its implementation in Vivado.
- **Key Points & Concepts:**
  - **Core Characteristics of Dataflow Modeling:**
    - Focuses on the flow of data from inputs to outputs through logical operations.
    - Uses **Boolean equations** with logical operators (`and`, `or`, `xor`, etc.) and **concurrent signal assignment statements** (`<=`) that execute in parallel.
    - Considered the simplest modeling style for combinational circuits and basic logic designs.
  - **Advantages:**
    - Simple, compact, and easy-to-understand code.
    - Boolean equations are written directly, making combinational logic quick to implement.
  - **Disadvantages:**
    - Not suitable for large, complex sequential systems containing thousands or millions of gates, where deriving Boolean equations is impractical.
  - **Vivado Walkthrough:**
    - Demonstrated the Half Adder dataflow code in Vivado, showing the generated RTL schematic (`XOR` gate for `SUM`, `AND` gate for `CARRY`) and behavioral simulation waveform (forcing `A = '1'`, `B = '1'` for 100 ns produces `SUM = '0'`, `CARRY = '1'`).
- **VHDL Implementation:**
  ```vhdl
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;

  entity half_adder is
      Port (
          A, B       : in  STD_LOGIC;
          SUM, CARRY : out STD_LOGIC
      );
  end half_adder;

  architecture Dataflow of half_adder is
  begin
      SUM   <= A xor B;
      CARRY <= A and B;
  end Dataflow;
  ```

---

## Lecture 30: VHDL Programming – Quiz 1
- **Video:** https://www.youtube.com/watch?v=Eyy557OAFTg
- **Overview:** A 12-question rapid-fire review quiz (1 mark each, no negative marking, 15 seconds per question) testing understanding of Behavioral, Structural, and Dataflow modeling styles.
- **Key Points & Concepts:**
  - **Q1 — Answer: C (`Behavioral modeling`):** Describes what the circuit does rather than any internal structure.
  - **Q2 — Answer: A (`Structural modeling`):** Closest to actual hardware because it uses components, modules, and interconnections.
  - **Q3 — Answer: B (`Concurrent signal assignments`):** Dataflow modeling uses concurrent statements that execute in parallel.
  - **Q4 — Answer: C (`Behavioral modeling`):** Follows the highest level of abstraction by describing circuit behavior without internal structure.
  - **Q5 — Answer: C (`Signal assignment operator`):** Dataflow modeling uses `<=` to perform parallel signal assignments.
  - **Q6 — Answer: B (`Component connection`):** In `U1: xor_gate port map (...)`, `U1` is the instance name, `xor_gate` is the component, and `port map` connects signals to component ports.
  - **Q7 — Answer: C (`Behavioral modeling`):** Uses `if-else`, `case`, and sequential logic statements, making complex circuits easier to understand.
  - **Q8 — Answer: B (`Decision-making control logic`):** `if` statements in VHDL represent conditional control logic for decision-making.
  - **Q9 — Answer: A (`Structural modeling`):** Supports hierarchical systems via components, modules, and interconnections.
  - **Q10 — Answer: D (`Create sequential execution block`):** The `process` block inside an architecture executes sequential statements one after another.
  - **Q11 — Answer: D (`They help detect logic errors before hardware implementation`):** Simulation waveforms verify input-output behavior and code correctness prior to FPGA deployment.
  - **Q12 — Answer: C (`if A > B then Y <= A; end if;`):** Behavioral modeling uses sequential statements such as `if-else` conditions.

---

## Lecture 31: First VHDL Code in Vivado
- **Video:** https://www.youtube.com/watch?v=manudOBTJTI
- **Overview:** Begins the Combinational Circuits chapter with a complete step-by-step Vivado workflow—project creation, VHDL source creation, RTL schematic generation, and behavioral simulation—using a 2-input AND gate.
- **Key Points & Concepts:**
  - **Creating a Vivado Project:**
    - Select **Create Project** -> **RTL Project** (Register Transfer Level) -> choose an FPGA board/part (default compatible part works for simulation and schematic generation).
    - **Dashboard Layout:** **Flow Navigator** (left: Add Sources, Simulation, RTL Analysis, Synthesis, Implementation, Generate Bitstream), **Sources & Workspace** (center), **Messages & Reports** (bottom: errors/warnings), and **Project Summary** (right).
  - **Adding Design Sources & Defining Ports:**
    - Click **Add Sources** -> **Add or create design sources** -> **Create File** (Language: VHDL).
    - **Port Directions:** `in` (input), `out` (output), `inout` (bidirectional, typically used for multi-bit buses/vectors).
  - **RTL Schematic & Behavioral Simulation:**
    - **RTL Schematic:** Flow Navigator -> **RTL Analysis** -> **Open Elaborated Design** -> **Schematic** converts the VHDL code into a hardware gate representation.
    - **Behavioral Simulation:** Flow Navigator -> **Simulation** -> **Run Simulation** -> **Run Behavioral Simulation**.
    - **Force Clock:** Automatically generates repeating 0/1 waveforms by configuring **Radix** (`Binary`), **Leading Edge Value**, **Trailing Edge Value**, **Period** (e.g., `100 ns` / `120 ns`), **Duty Cycle** (percentage of period spent at leading edge), and **Starting After Time Offset** (initial delay, e.g., `10 ns`).
    - Run for a fixed duration (e.g., `900 ns`) and click **Zoom Fit** to verify `Y = '1'` only when `A = '1'` and `B = '1'`.
- **VHDL Implementation:**
  ```vhdl
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;

  entity and_gate is
      Port (
          A : in  STD_LOGIC;
          B : in  STD_LOGIC;
          Y : out STD_LOGIC
      );
  end and_gate;

  architecture Behavioral of and_gate is
  begin
      Y <= A and B;
  end Behavioral;
  ```

---

## Lecture 32: Logic Gates using VHDL
- **Video:** https://www.youtube.com/watch?v=6OpQQIHzVp4
- **Overview:** Reviews all seven fundamental logic gates (Basic, Universal, and Derived) with their truth tables and symbols, and implements all seven simultaneously in Vivado using Dataflow modeling.
- **Key Points & Concepts:**
  - **Classification of Logic Gates:**
    - **Basic Gates:** `AND` (logical multiplication, `1` when all inputs are `1`), `OR` (logical addition, `1` when at least one input is `1`), and `NOT` (logical inversion; symbol is a buffer triangle with an inversion bubble).
    - **Universal Gates:** `NAND` (NOT + AND, `0` only when all inputs are `1`) and `NOR` (NOT + OR, `1` only when all inputs are `0`). Called universal because any digital circuit can be built using only NAND or only NOR gates.
    - **Derived Gates:** `XOR` (Exclusive OR, `1` when inputs are different—also known as an **odd ones detector**) and `XNOR` (inverse of XOR, `1` when inputs are the same).
  - **Vivado IDE Dark Theme Tip:** Enable via **Tools** -> **Settings** -> **Try the new Vivado IDE** (restart), then **Tools** -> **Settings** -> **Text Editor** -> **VHDL** -> **Dark**.
  - **RTL Schematic & Simulation:**
    - Vivado does not have dedicated NAND/NOR symbols in the elaborated schematic, so it renders them as AND/OR gates with complemented outputs.
    - Verified all four input combinations (`00`, `01`, `10`, `11`) in Behavioral Simulation using **Force Constant** (`Binary` radix, 100 ns per combination).
- **VHDL Implementation:**
  ```vhdl
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;

  entity logic_gates is
      Port (
          A, B : in  STD_LOGIC;
          Y_AND, Y_OR, Y_NOT, Y_NAND, Y_NOR, Y_XOR, Y_XNOR : out STD_LOGIC
      );
  end logic_gates;

  architecture Dataflow of logic_gates is
  begin
      Y_AND  <= A and B;
      Y_OR   <= A or B;
      Y_NOT  <= not A;
      Y_NAND <= A nand B;
      Y_NOR  <= A nor B;
      Y_XOR  <= A xor B;
      Y_XNOR <= A xnor B;
  end Dataflow;
  ```

---

## Lecture 33: Half Adder using Behavioral Modeling in VHDL
- **Video:** https://www.youtube.com/watch?v=wS5UbGihynA
- **Overview:** Implements a Half Adder combinational circuit in Vivado using Behavioral modeling (`process` block and `if-elsif-else` statements) and explains the resulting RTL schematic and simulation.
- **Key Points & Concepts:**
  - **Half Adder Basics:**
    - A combinational circuit that adds two single-bit binary inputs (`A`, `B`) without a carry-in from a previous stage, producing `SUM` (`A xor B`) and `CARRY` (`A and B`).
    - Truth table: `0+0 -> SUM=0, CARRY=0`; `0+1 -> SUM=1, CARRY=0`; `1+0 -> SUM=1, CARRY=0`; `1+1 -> SUM=0, CARRY=1`.
  - **Behavioral Implementation:**
    - Uses `process(A, B)` with sequential `if-elsif-else` statements. (In the lecture walkthrough, the two middle cases `01` and `10` are also shown combined into a single `else` branch, while the reference code lists all four cases explicitly.)
  - **Vivado RTL Schematic Analysis:**
    - Behavioral `if-elsif-else` conditions synthesize into `RTL_EQ` comparator blocks, an `AND` gate, and 2:1 multiplexers.
    - Note on Vivado MUX convention: when select line `S = 1`, input `I0` (`S == 1'b1`) is routed to the output; when `S = 0`, input `I1` is routed to the output.
  - **Simulation Verification:** Verified `A = '1'`, `B = '1'` via Force Constant for 100 ns, yielding `SUM = '0'` and `CARRY = '1'`.
- **VHDL Implementation:**
  ```vhdl
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;

  entity half_adder_behav is
      Port (A, B : in STD_LOGIC; SUM, CARRY : out STD_LOGIC);
  end half_adder_behav;

  architecture Behavioral of half_adder_behav is
  begin
      process(A, B)
      begin
          if (A = '0' and B = '0') then
              SUM <= '0'; CARRY <= '0';
          elsif (A = '0' and B = '1') then
              SUM <= '1'; CARRY <= '0';
          elsif (A = '1' and B = '0') then
              SUM <= '1'; CARRY <= '0';
          else
              SUM <= '0'; CARRY <= '1';
          end if;
      end process;
  end Behavioral;
  ```

---

## Lecture 34: Half Adder using Structural Modeling in VHDL
- **Video:** https://www.youtube.com/watch?v=VTwo1CcS7A0
- **Overview:** Implements the Half Adder in Vivado using Structural modeling by creating separate Dataflow source files for the XOR and AND gates and connecting them via component declarations and port mapping.
- **Key Points & Concepts:**
  - **Multi-File Structural Design:**
    - Create two separate VHDL design sources (`xor2_gate` and `and2_gate`) using Dataflow modeling, then create a top-level design source (`half_adder_struct`) using Structural modeling.
  - **Editor Font Size Tip:** Increase code readability in Vivado via **Tools** -> **Settings** -> **Text Editor** -> **Fonts and Colors** (e.g., size `25`).
  - **Component Declaration & Port Mapping:**
    - Each `component` declared inside the `Structural` architecture must match the corresponding `entity` name.
    - Instances `U1` (`xor2_gate`) and `U2` (`and2_gate`) connect the component ports (`X`, `Y`, `Z`) to the top-level Half Adder ports (`A`, `B`, `SUM`, `CARRY`) using `port map`.
  - **RTL Schematic & Simulation:**
    - The elaborated schematic displays two hierarchical component blocks (`U1` and `U2`) wired to `A`, `B`, `SUM`, and `CARRY`.
    - Behavioral simulation with `A = '1'`, `B = '1'` for 100 ns confirms `SUM = '0'` and `CARRY = '1'`.
- **VHDL Implementation:**
  ```vhdl
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;

  entity xor2_gate is
      Port (X, Y : in STD_LOGIC; Z : out STD_LOGIC);
  end xor2_gate;
  architecture Dataflow of xor2_gate is begin Z <= X xor Y; end Dataflow;

  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;
  entity and2_gate is
      Port (X, Y : in STD_LOGIC; Z : out STD_LOGIC);
  end and2_gate;
  architecture Dataflow of and2_gate is begin Z <= X and Y; end Dataflow;

  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;
  entity half_adder_struct is
      Port (A, B : in STD_LOGIC; SUM, CARRY : out STD_LOGIC);
  end half_adder_struct;

  architecture Structural of half_adder_struct is
      component xor2_gate Port (X, Y : in STD_LOGIC; Z : out STD_LOGIC); end component;
      component and2_gate Port (X, Y : in STD_LOGIC; Z : out STD_LOGIC); end component;
  begin
      U1: xor2_gate port map (X => A, Y => B, Z => SUM);
      U2: and2_gate port map (X => A, Y => B, Z => CARRY);
  end Structural;
  ```

---

## Lecture 35: Half Adder using Dataflow Modeling in VHDL
- **Video:** https://www.youtube.com/watch?v=KStJclJtZSw
- **Overview:** Implements the Half Adder in Vivado using Dataflow modeling and compares its concise code and direct gate-level RTL schematic against Behavioral and Structural modeling.
- **Key Points & Concepts:**
  - **Direct Boolean Equations:** Uses concurrent signal assignments (`SUM <= A xor B;` and `CARRY <= A and B;`), making it the shortest and simplest modeling style for combinational circuits.
  - **Comparison of RTL Schematics Across Modeling Styles:**
    - **Behavioral:** Generates `RTL_EQ` comparators and multiplexers to implement `if-elsif-else` branches.
    - **Structural:** Generates interconnected sub-module instances (`U1`, `U2`).
    - **Dataflow:** Directly synthesizes the Boolean expressions into a single `XOR` gate and a single `AND` gate.
  - **Simulation Verification:** Tested all four input combinations (`00`, `01`, `10`, `11`) via Force Constant for 100 ns each, verifying `SUM` and `CARRY` across the full truth table.
- **VHDL Implementation:**
  ```vhdl
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;

  entity half_adder_dataflow is
      Port (A, B : in STD_LOGIC; SUM, CARRY : out STD_LOGIC);
  end half_adder_dataflow;

  architecture Dataflow of half_adder_dataflow is
  begin
      SUM   <= A xor B;
      CARRY <= A and B;
  end Dataflow;
  ```

---

## Lecture 36: Full Adder using VHDL
- **Video:** https://www.youtube.com/watch?v=Q0Ebr4Poevo
- **Overview:** Explains why a Full Adder is needed for multi-bit addition, derives its Boolean equations from the 8-row truth table, and implements it in Vivado using Dataflow modeling.
- **Key Points & Concepts:**
  - **Why Full Adder?** A Half Adder only adds two single-bit inputs (`A`, `B`) and cannot accept an incoming carry (`CIN`) from a previous addition stage during multi-bit binary addition.
  - **Full Adder Specification:**
    - Combinational circuit with **3 inputs** (`A`, `B`, `CIN`) and **2 outputs** (`SUM`, `COUT`), yielding $2^3 = 8$ input combinations.
  - **Boolean Derivation (from Minterms):**
    - **Sum:** $\text{SUM} = A'B'C_{\text{in}} + A'BC_{\text{in}}' + AB'C_{\text{in}}' + ABC_{\text{in}}$, which simplifies to `A xor B xor CIN`.
    - **Carry Out:** `COUT = (A and B) or (B and CIN) or (A and CIN)`.
  - **Choice of Modeling Style:** Dataflow modeling is preferred over Behavioral (which would require 8 `if-elsif` branches) and Structural (which would require 7 gate instances: 2 XOR, 3 AND, 2 OR).
  - **RTL Schematic & Simulation:**
    - Elaborated schematic shows 2 XOR gates (for `SUM`) and 3 AND gates feeding 2 OR gates (for `COUT`).
    - Behavioral simulation across all 8 input combinations (`000` through `111`) confirms correct `SUM` and `COUT` waveforms.
- **VHDL Implementation:**
  ```vhdl
  library IEEE;
  use IEEE.STD_LOGIC_1164.ALL;

  entity full_adder is
      Port (A, B, CIN : in STD_LOGIC; SUM, COUT : out STD_LOGIC);
  end full_adder;

  architecture Dataflow of full_adder is
  begin
      SUM  <= A xor B xor CIN;
      COUT <= (A and B) or (B and CIN) or (A and CIN);
  end Dataflow;
  ```

---

# VHDL Study Notes — Part 4 (Lectures 37–48)

---

## Lecture 37: Half Subtractor using VHDL
- **Video:** https://www.youtube.com/watch?v=2cNuLDUAcRg
- **Overview:** Introduces the half subtractor combinational circuit for subtracting two single-bit binary inputs (`A - B`) without an input borrow, derives its truth table, Boolean equations, and logic diagram, and implements it in Vivado using Dataflow modeling.
- **Key Points & Concepts:**
  - **Definition & Purpose:** A half subtractor is a combinational circuit that subtracts one single-bit binary input (`B`) from another (`A`) without considering an incoming borrow from a previous stage. It produces two outputs: **Difference (`DIFF`)** (the subtraction result) and **Borrow (`BORROW`)** (indicating whether a borrow was required).
  - **Binary Borrow Example (`0 - 1`):** When subtracting a larger bit (`1`) from a smaller bit (`0`), a borrow of `1` is taken from the next stage, turning `0` into `10` in binary (`2` in decimal). Thus `2 - 1 = 1`, giving `DIFF = 1` and `BORROW = 1`.
  - **Truth Table (`A - B`):**

    | `A` | `B` | `DIFF` | `BORROW` |
    | :-: | :-: | :----: | :------: |
    |  0  |  0  |   0    |    0     |
    |  0  |  1  |   1    |    1     |
    |  1  |  0  |   1    |    0     |
    |  1  |  1  |   0    |    0     |

  - **Boolean Equations & Logic Diagram:**
    - `DIFF = A'B + AB' = A ⊕ B` (implemented with one XOR gate).
    - `BORROW = A'B` (implemented with one NOT gate on `A` and one AND gate).
  - **VHDL Implementation & Verification:** Implemented using **Dataflow modeling** (`<=` concurrent signal assignments with `xor`, `not`, `and`). Vivado's RTL elaborated schematic directly maps the equations to an XOR gate and an AND gate (with an inverted input bubble on `A`), and behavioral simulation confirms all four input combinations (`00`, `01`, `10`, `11`).

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_subtractor is
    Port (A, B : in STD_LOGIC; DIFF, BORROW : out STD_LOGIC);
end half_subtractor;

architecture Dataflow of half_subtractor is
begin
    DIFF   <= A xor B;
    BORROW <= (not A) and B;
end Dataflow;
```

---

## Lecture 38: Full Subtractor using VHDL
- **Video:** https://www.youtube.com/watch?v=ETnOvmPySSk
- **Overview:** Explains how a full subtractor overcomes the half subtractor's limitation by accepting an incoming borrow (`BIN`) for multi-bit subtraction, derives its truth table and Boolean expressions, and implements it in Vivado using Dataflow modeling.
- **Key Points & Concepts:**
  - **Limitation of Half Subtractor:** A half subtractor has no terminal to accept an incoming borrow from a previous stage, making it unsuitable on its own for multi-bit binary subtraction.
  - **Definition & Operation (`A - B - BIN`):** A full subtractor is a combinational circuit that subtracts three single-bit inputs—`A`, `B`, and `BIN` (input borrow from the previous stage)—and produces two outputs: **Difference (`DIFF`)** and **Borrow Out (`BOUT`)**.
  - **Truth Table (`A - B - BIN`):**

    | `A` | `B` | `BIN` | `DIFF` | `BOUT` |
    | :-: | :-: | :---: | :----: | :----: |
    |  0  |  0  |   0   |   0    |   0    |
    |  0  |  0  |   1   |   1    |   1    |
    |  0  |  1  |   0   |   1    |   1    |
    |  0  |  1  |   1   |   0    |   1    |
    |  1  |  0  |   0   |   1    |   0    |
    |  1  |  0  |   1   |   0    |   0    |
    |  1  |  1  |   0   |   0    |   0    |
    |  1  |  1  |   1   |   1    |   1    |

  - **Boolean Equations & Simplification:**
    - Sum-of-minterms for `DIFF`: `A'B'BIN + A'BBIN' + AB'BIN' + ABBIN`, which simplifies identically to the full adder sum form: `DIFF = A ⊕ B ⊕ BIN`.
    - Simplified borrow-out expression: `BOUT = A'B + (A ⊕ B)' · BIN` (where `(A ⊕ B)'` is `A XNOR B`).
  - **Logic Diagram & Vivado Verification:** Built with two XOR gates for `DIFF`, an inverter + AND gate for `A'B`, an XNOR/XOR-inverted + AND gate for `(A ⊕ B)' · BIN`, and an OR gate combining both terms for `BOUT`. Behavioral simulation in Vivado verifies all eight combinations (e.g., `0-0-0 -> 0,0`, `0-0-1 -> 1,1`, `0-1-1 -> 0,1`, `1-1-1 -> 1,1`).

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_subtractor is
    Port (A, B, BIN : in STD_LOGIC; DIFF, BOUT : out STD_LOGIC);
end full_subtractor;

architecture Dataflow of full_subtractor is
begin
    DIFF <= A xor B xor BIN;
    BOUT <= ((not A) and B) or ((not (A xor B)) and BIN);
end Dataflow;
```

---

## Lecture 39: Ripple Carry Adder using VHDL
- **Video:** https://www.youtube.com/watch?v=wS2R0UBmrco
- **Overview:** Introduces multi-bit binary addition using a 4-bit Ripple Carry Adder (RCA) built by cascading four full adders in series, and demonstrates its Structural modeling implementation and simulation in Vivado.
- **Key Points & Concepts:**
  - **Why Ripple Carry Adder:** Half adders and full adders only add single-bit numbers, whereas real digital systems add 4-bit, 8-bit, 16-bit, or larger numbers. A **Ripple Carry Adder** is a combinational circuit formed by connecting multiple full adders in series so the carry output of each stage feeds the carry input of the next stage.
  - **Origin of the Name:** The carry does not reach all stages instantaneously; instead, it propagates stage-by-stage from LSB (`FA0`) to MSB (`FA3`) like ripples moving through water.
  - **4-Bit RCA Architecture & Signals:**
    - **External Input Ports:** `A(3 downto 0)`, `B(3 downto 0)`, and `CIN`.
    - **External Output Ports:** `SUM(3 downto 0)` and `COUT`.
    - **Internal (Intermediate) Signals:** Internal carries `C(1)`, `C(2)`, `C(3)` are not externally visible, so they are declared as `signal`s inside the `architecture` rather than in the `entity` port list.
  - **Structural Modeling:** Reuses the previously built `full_adder` entity as a `component`, instantiating four copies (`FA0`–`FA3`) and connecting them via `port map`.
  - **RTL Schematic & Simulation:** Vivado's RTL schematic shows thick lines for 4-bit `STD_LOGIC_VECTOR` buses (`A`, `B`, `SUM`) and thin lines for single-bit signals. Behavioral simulation adding `A = 1010` (`10`) + `B = 1000` (`8`) with `CIN = 0` yields `SUM = 0010` (`2`) and `COUT = 1`, representing `10010` (`18` decimal / `0x12` hex).

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_carry_adder_4bit is
    Port (
        A, B : in  STD_LOGIC_VECTOR(3 downto 0);
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end ripple_carry_adder_4bit;

architecture Structural of ripple_carry_adder_4bit is
    component full_adder
        Port (A, B, CIN : in STD_LOGIC; SUM, COUT : out STD_LOGIC);
    end component;
    signal C : STD_LOGIC_VECTOR(4 downto 0);
begin
    C(0) <= CIN;
    FA0: full_adder port map (A(0), B(0), C(0), SUM(0), C(1));
    FA1: full_adder port map (A(1), B(1), C(1), SUM(1), C(2));
    FA2: full_adder port map (A(2), B(2), C(2), SUM(2), C(3));
    FA3: full_adder port map (A(3), B(3), C(3), SUM(3), C(4));
    COUT <= C(4);
end Structural;
```

---

## Lecture 40: Carry Look-Ahead Adder using VHDL (Part 1)
- **Video:** https://www.youtube.com/watch?v=vWVqjlNYe7Q
- **Overview:** Explains the carry propagation delay limitation of ripple carry adders and derives the Carry Look-Ahead Adder (CLA) theory, including carry generate (`G`), carry propagate (`P`), and expanded carry/sum equations.
- **Key Points & Concepts:**
  - **Ripple Carry Delay Problem:** In an RCA, each full adder stage must wait for the previous stage's carry output before producing its valid sum and carry. For wider adders (16-bit, 32-bit), this **carry propagation delay** makes addition significantly slower.
  - **Carry Look-Ahead Idea:** Instead of waiting for carries to ripple through previous stages, a **Carry Look-Ahead Adder (CLA)** predicts future carries in advance using only the primary inputs `A`, `B`, and initial carry `C0`.
  - **Modified Full Adder Carry Equation:** Rewriting `COUT = AB + BCIN + ACIN` into:
    - `COUT = (A · B) + (A ⊕ B) · CIN = G + P · CIN`
    - **Carry Generator (`G_i = A_i · B_i`):** When both `A_i = 1` and `B_i = 1`, `G_i = 1`, so a carry is automatically generated regardless of `C_i`.
    - **Carry Propagator (`P_i = A_i ⊕ B_i`):** When `A_i` and `B_i` differ, `P_i = 1` and `G_i = 0`, so `C_i` propagates directly to `C_{i+1}`.
  - **4-Bit CLA Equations:**
    - `P_i = A_i ⊕ B_i`, `G_i = A_i · B_i`, and `S_i = P_i ⊕ C_i`
    - `C1 = G0 + P0·C0`
    - `C2 = G1 + P1·G0 + P1·P0·C0`
    - `C3 = G2 + P2·G1 + P2·P1·G0 + P2·P1·P0·C0`
    - `C4 = G3 + P3·G2 + P3·P2·G1 + P3·P2·P1·G0 + P3·P2·P1·P0·C0`
  - **Eliminating Propagation Delay:** Because `C0` is available immediately and every `P_i` and `G_i` depends only on `A_i` and `B_i` (also available at the start), all carries `C1`–`C4` are computed in parallel without waiting for earlier carries.

*(No `--- VHDL CODE ---` section in Lecture 40; VHDL implementation is covered in Lecture 41.)*

---

## Lecture 41: Carry Look-Ahead Adder using VHDL (Part 2)
- **Video:** https://www.youtube.com/watch?v=5l-0RliRQd4
- **Overview:** Translates the 4-bit Carry Look-Ahead Adder theory into VHDL, discussing the Partial Full Adder (PFA) structural decomposition in the lecture walkthrough and providing a clean Dataflow VHDL implementation.
- **Key Points & Concepts:**
  - **Partial Full Adder (PFA) Concept (Walkthrough):** Removing the carry-out gates from a full adder leaves a circuit that takes `A`, `B`, `CIN` and outputs `S = A ⊕ B ⊕ CIN`, `P = A ⊕ B`, and `G = A · B`. Four PFAs can be connected structurally with a carry-lookahead logic block computing `C1`, `C2`, `C3`, and `C4`.
  - **Signals & Ports:**
    - **External Inputs:** `A(3 downto 0)`, `B(3 downto 0)`, `CIN`.
    - **External Outputs:** `SUM(3 downto 0)`, `COUT`.
    - **Internal Signals:** Propagate vector `P(3 downto 0)`, generate vector `G(3 downto 0)`, and carry vector `C(4 downto 0)`.
  - **Dataflow Implementation (Reference Code):** Computes `P <= A xor B` and `G <= A and B` in parallel across all 4 bits, evaluates `C(1)` through `C(4)` using the expanded CLA equations, and outputs `SUM <= P xor C(3 downto 0)` and `COUT <= C(4)`.
  - **Simulation Note:** Produces the exact same functional addition waveforms as the 4-bit Ripple Carry Adder, but with look-ahead carry logic in the RTL schematic.

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cla_adder_4bit is
    Port (
        A, B : in  STD_LOGIC_VECTOR(3 downto 0);
        CIN  : in  STD_LOGIC;
        SUM  : out STD_LOGIC_VECTOR(3 downto 0);
        COUT : out STD_LOGIC
    );
end cla_adder_4bit;

architecture Dataflow of cla_adder_4bit is
    signal P, G : STD_LOGIC_VECTOR(3 downto 0);
    signal C    : STD_LOGIC_VECTOR(4 downto 0);
begin
    P <= A xor B;
    G <= A and B;
    C(0) <= CIN;
    C(1) <= G(0) or (P(0) and C(0));
    C(2) <= G(1) or (P(1) and G(0)) or (P(1) and P(0) and C(0));
    C(3) <= G(2) or (P(2) and G(1)) or (P(2) and P(1) and G(0)) or (P(2) and P(1) and P(0) and C(0));
    C(4) <= G(3) or (P(3) and G(2)) or (P(3) and P(2) and G(1)) or (P(3) and P(2) and P(1) and G(0))
            or (P(3) and P(2) and P(1) and P(0) and C(0));
    SUM  <= P xor C(3 downto 0);
    COUT <= C(4);
end Dataflow;
```

---

## Lecture 42: 2x1 Multiplexer using VHDL
- **Video:** https://www.youtube.com/watch?v=D89zJ6lQvxw
- **Overview:** Introduces multiplexers ("many-to-one" circuits), explains the `2x1` MUX truth table, select-line formula, and Boolean equation, and demonstrates VHDL implementation and simulation in Vivado.
- **Key Points & Concepts:**
  - **Multiplexer (MUX) Concept:** A combinational circuit that selects one input from multiple available input lines and forwards it to a single output line under the control of **select lines** (often called a **many-to-one** circuit).
  - **Select Line Formula:** `n = log2(N)` (equivalently `N = 2^n`), where `N` is the number of input lines and `n` is the number of select lines. For a `2x1` MUX (`N = 2`), `n = log2(2) = 1` select line (`S`).
  - **Truth Table:**

    | `S` | `Y`  |
    | :-: | :--: |
    |  0  | `I0` |
    |  1  | `I1` |

  - **Boolean Equation & Logic Diagram:** `Y = (I0 · S') + (I1 · S)`, built using a NOT gate for `S'`, two AND gates, and one OR gate.
  - **VHDL Implementation:** The lecture walkthrough demonstrates Dataflow modeling (`Y <= (I0 and not S) or (I1 and S);`), while the reference code below uses Behavioral modeling with a `process(I0, I1, S)` and `if-else` statement. Vivado simulation with `I0 = 1`, `I1 = 0` confirms `Y = 1` when `S = 0` and `Y = 0` when `S = 1`.

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_2to1 is
    Port (I0, I1, S : in STD_LOGIC; Y : out STD_LOGIC);
end mux_2to1;

architecture Behavioral of mux_2to1 is
begin
    process(I0, I1, S)
    begin
        if (S = '0') then
            Y <= I0;
        else
            Y <= I1;
        end if;
    end process;
end Behavioral;
```

---

## Lecture 43: 4x1 Multiplexer using VHDL
- **Video:** https://www.youtube.com/watch?v=dLGJO1EP9H8
- **Overview:** Extends multiplexer design to a `4x1` MUX with 2 select lines, derives its truth table and Boolean expression, and implements it using Behavioral modeling (`case` statement) in Vivado.
- **Key Points & Concepts:**
  - **Select Lines for 4x1 MUX:** Using `n = log2(N)` with `N = 4`, `n = log2(4) = 2` select lines (`S1`, `S0`) are required to select one of four inputs (`I0`–`I3`).
  - **Truth Table:**

    | `S1` | `S0` | `Y`  |
    | :--: | :--: | :--: |
    |  0   |  0   | `I0` |
    |  0   |  1   | `I1` |
    |  1   |  0   | `I2` |
    |  1   |  1   | `I3` |

  - **Boolean Equation:** `Y = I0·S1'·S0' + I1·S1'·S0 + I2·S1·S0' + I3·S1·S0`.
  - **Behavioral Modeling with `case`:** Inside a `process` block, a `case` statement checks the 2-bit select vector (`"00"`, `"01"`, `"10"`, `"11"` / `when others`) to route the selected input to `Y`. Including `when others` acts as a safety branch for uninitialized/unknown simulation states (`U`, `X`).
  - **Vivado RTL & Simulation:** Vivado synthesizes the `case` statement directly into an `RTL_MUX` block. Simulating `I0=1, I1=0, I2=1, I3=0` with `S = "10"` yields `Y = 1` (`I2`).

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_4to1 is
    Port (I : in STD_LOGIC_VECTOR(3 downto 0); S : in STD_LOGIC_VECTOR(1 downto 0); Y : out STD_LOGIC);
end mux_4to1;

architecture Behavioral of mux_4to1 is
begin
    process(I, S)
    begin
        case S is
            when "00"   => Y <= I(0);
            when "01"   => Y <= I(1);
            when "10"   => Y <= I(2);
            when others => Y <= I(3);
        end case;
    end process;
end Behavioral;
```

---

## Lecture 44: 1x2 Demultiplexer using VHDL
- **Video:** https://www.youtube.com/watch?v=C4dHgWIHrYQ
- **Overview:** Introduces demultiplexers ("one-to-many" data distribution circuits), derives the `1x2` DEMUX truth table and equations, and verifies its VHDL implementation in Vivado.
- **Key Points & Concepts:**
  - **Demultiplexer (DEMUX) Concept:** Performs the opposite operation of a multiplexer—it takes data from a **single input line** and routes it to one of many output lines (**one-to-many** circuit, used in data distribution).
  - **Select Line Formula:** `n = log2(N)`, where `N` is the number of **output** lines. For a `1x2` DEMUX (`N = 2`), `n = log2(2) = 1` select line (`S`).
  - **Truth Table (Input `I` / `DIN`):**

    | `S` | `Y0` | `Y1` |
    | :-: | :--: | :--: |
    |  0  | `I`  |  0   |
    |  1  |  0   | `I`  |

  - **Boolean Equations & Logic Diagram:** `Y0 = I · S'` and `Y1 = I · S`, implemented with two AND gates and one inverter on `S`.
  - **VHDL Implementation & Verification:** The lecture walkthrough uses Dataflow boolean operators (`I and not S`, `I and S`), while the reference code uses Dataflow conditional signal assignment (`when ... else`). Behavioral simulation with `DIN = 1` confirms `Y0 = 1, Y1 = 0` for `S = 0` and `Y0 = 0, Y1 = 1` for `S = 1`.

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity demux_1to2 is
    Port (DIN, S : in STD_LOGIC; Y0, Y1 : out STD_LOGIC);
end demux_1to2;

architecture Dataflow of demux_1to2 is
begin
    Y0 <= DIN when S = '0' else '0';
    Y1 <= DIN when S = '1' else '0';
end Dataflow;
```

---

## Lecture 45: 1x4 Demultiplexer using VHDL
- **Video:** https://www.youtube.com/watch?v=Oz3N3FHAKaA
- **Overview:** Extends demultiplexer design to a `1x4` DEMUX with 2 select lines, derives its truth table and Boolean equations, and demonstrates Dataflow (walkthrough) and Behavioral `case` (reference code) implementations.
- **Key Points & Concepts:**
  - **Select Lines for 1x4 DEMUX:** With `N = 4` output lines, `n = log2(4) = 2` select lines (`S1`, `S0`) are required to route the single input (`I` / `DIN`) to one of `Y0`–`Y3`.
  - **Truth Table:**

    | `S1` | `S0` | `Y0` | `Y1` | `Y2` | `Y3` |
    | :--: | :--: | :--: | :--: | :--: | :--: |
    |  0   |  0   | `I`  |  0   |  0   |  0   |
    |  0   |  1   |  0   | `I`  |  0   |  0   |
    |  1   |  0   |  0   |  0   | `I`  |  0   |
    |  1   |  1   |  0   |  0   |  0   | `I`  |

  - **Boolean Equations:**
    - `Y0 = I · S1' · S0'`
    - `Y1 = I · S1' · S0`
    - `Y2 = I · S1 · S0'`
    - `Y3 = I · S1 · S0`
  - **VHDL Implementation:** The Vivado walkthrough implements the four Boolean equations in Dataflow modeling (converting directly to AND gates in RTL schematic), and assigns `case`-statement Behavioral modeling as homework—shown in the reference code below, which defaults `Y <= "0000"` before setting the selected bit `Y(i) <= DIN`.

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity demux_1to4 is
    Port (DIN : in STD_LOGIC; S : in STD_LOGIC_VECTOR(1 downto 0); Y : out STD_LOGIC_VECTOR(3 downto 0));
end demux_1to4;

architecture Behavioral of demux_1to4 is
begin
    process(DIN, S)
    begin
        Y <= "0000";
        case S is
            when "00"   => Y(0) <= DIN;
            when "01"   => Y(1) <= DIN;
            when "10"   => Y(2) <= DIN;
            when others => Y(3) <= DIN;
        end case;
    end process;
end Behavioral;
```

---

## Lecture 46: 4x2 Encoder using VHDL
- **Video:** https://www.youtube.com/watch?v=o1OHOgItIM0
- **Overview:** Introduces encoders as circuits that compress `2^m` input lines into an `m`-bit binary code, covers the `4x2` encoder's truth table, equations, and single-active-input limitation, and implements it using Behavioral `case` statements.
- **Key Points & Concepts:**
  - **Encoder Concept & Formula:** An encoder converts `N = 2^m` input lines into `m` output lines, where the output represents the binary code of the active input (reducing wiring). For `N = 4` inputs, `m = 2` outputs.
  - **Basic Encoder Rule (Limitation):** Only **one** input should be active (`1`) at a time; if multiple inputs are active simultaneously, the output of a basic encoder becomes undefined (solved later by priority encoders).
  - **Truth Table:**

    | `I3` | `I2` | `I1` | `I0` | `Y1` | `Y0` |
    | :--: | :--: | :--: | :--: | :--: | :--: |
    |  0   |  0   |  0   |  1   |  0   |  0   |
    |  0   |  0   |  1   |  0   |  0   |  1   |
    |  0   |  1   |  0   |  0   |  1   |  0   |
    |  1   |  0   |  0   |  0   |  1   |  1   |

  - **Boolean Equations:** `Y0 = I1 + I3` and `Y1 = I2 + I3` (two OR gates).
  - **Behavioral VHDL & Vivado Synthesis:** Uses a `process` with a `case` statement over the 4-bit input vector (`"0001"`, `"0010"`, `"0100"`, `"1000"`, and `when others => "00"` as a safety default). Vivado synthesizes the `case` lookup into `RTL_ROM` blocks, and simulation verifies `"0001" -> "00"` and `"0100" -> "10"`.

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_4to2 is
    Port (D : in STD_LOGIC_VECTOR(3 downto 0); Y : out STD_LOGIC_VECTOR(1 downto 0));
end encoder_4to2;

architecture Behavioral of encoder_4to2 is
begin
    process(D)
    begin
        case D is
            when "0001" => Y <= "00";
            when "0010" => Y <= "01";
            when "0100" => Y <= "10";
            when "1000" => Y <= "11";
            when others => Y <= "00";
        end case;
    end process;
end Behavioral;
```

---

## Lecture 47: 2x4 Decoder using VHDL
- **Video:** https://www.youtube.com/watch?v=puJP6z57Km4
- **Overview:** Explains decoders as the inverse of encoders (`m` binary inputs to `2^m` one-hot outputs), derives the `2x4` decoder truth table and Boolean equations, and covers its VHDL implementation.
- **Key Points & Concepts:**
  - **Decoder Concept & Formula:** A decoder performs the opposite operation of an encoder: it decodes `m` binary-coded input lines into `N = 2^m` output lines, activating **only one** output line per input combination while keeping all others `0`. For `m = 2` inputs, `N = 2^2 = 4` outputs.
  - **Truth Table:**

    | `I1` | `I0` | `Y3` | `Y2` | `Y1` | `Y0` |
    | :--: | :--: | :--: | :--: | :--: | :--: |
    |  0   |  0   |  0   |  0   |  0   |  1   |
    |  0   |  1   |  0   |  0   |  1   |  0   |
    |  1   |  0   |  0   |  1   |  0   |  0   |
    |  1   |  1   |  1   |  0   |  0   |  0   |

  - **Boolean Equations:**
    - `Y0 = I1' · I0'`
    - `Y1 = I1' · I0`
    - `Y2 = I1 · I0'`
    - `Y3 = I1 · I0`
  - **VHDL Implementation:** The lecture walkthrough implements the four minterm equations using Dataflow modeling and verifies `11 -> Y3=1` in Vivado simulation; the reference code below shows the Behavioral modeling version (with an active-high enable `EN` and `case` statement).

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoder_2to4 is
    Port (EN : in STD_LOGIC; A : in STD_LOGIC_VECTOR(1 downto 0); Y : out STD_LOGIC_VECTOR(3 downto 0));
end decoder_2to4;

architecture Behavioral of decoder_2to4 is
begin
    process(EN, A)
    begin
        if (EN = '0') then
            Y <= "0000";
        else
            case A is
                when "00"   => Y <= "0001";
                when "01"   => Y <= "0010";
                when "10"   => Y <= "0100";
                when others => Y <= "1000";
            end case;
        end if;
    end process;
end Behavioral;
```

---

## Lecture 48: Priority Encoder using VHDL
- **Video:** https://www.youtube.com/watch?v=usKhO8pQQzM
- **Overview:** Solves the basic encoder's multi-active-input limitation using a `4x2` priority encoder, explains its don't-care truth table and priority order, and implements it using Behavioral `if-elsif-else` statements in Vivado.
- **Key Points & Concepts:**
  - **Solving the Basic Encoder Limitation:** When multiple inputs are active simultaneously in a basic encoder, the output is undefined. A **priority encoder** assigns priority to higher-order inputs (largest numerical index: `I3 > I2 > I1 > I0`), encoding only the highest-priority active input and ignoring lower-priority ones.
  - **Truth Table (`X` = Don't Care):**

    | `I3` | `I2` | `I1` | `I0` | `Y1` | `Y0` |
    | :--: | :--: | :--: | :--: | :--: | :--: |
    |  0   |  0   |  0   |  1   |  0   |  0   |
    |  0   |  0   |  1   |  X   |  0   |  1   |
    |  0   |  1   |  X   |  X   |  1   |  0   |
    |  1   |  X   |  X   |  X   |  1   |  1   |

  - **Why Behavioral `if-elsif-else`:** Deriving minimal Boolean equations is less intuitive than expressing sequential priority checking. An `if-elsif-else` chain checks `D(3)` first, then `D(2)`, `D(1)`, `D(0)` from top to bottom, skipping lower-priority conditions once a match is found. (The reference code also includes a valid indicator output `V`, which is `'0'` when no input is active.)
  - **Vivado RTL Schematic & Simulation:** Vivado synthesizes the `if-elsif` chain into cascaded `2x1` multiplexers (decision-making hardware), with `I0` left unconnected since `I0 = 1` maps to `"00"`, matching the default. Simulation with `0011` (`I3=1, I2=1, I1=0, I0=0`) confirms `Y = "11"`, prioritizing `I3`.

```vhdl
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity priority_encoder_4to2 is
    Port (D : in STD_LOGIC_VECTOR(3 downto 0); Y : out STD_LOGIC_VECTOR(1 downto 0); V : out STD_LOGIC);
end priority_encoder_4to2;

architecture Behavioral of priority_encoder_4to2 is
begin
    process(D)
    begin
        V <= '1';
        if    D(3) = '1' then Y <= "11";
        elsif D(2) = '1' then Y <= "10";
        elsif D(1) = '1' then Y <= "01";
        elsif D(0) = '1' then Y <= "00";
        else
            Y <= "00"; V <= '0';
        end if;
    end process;
end Behavioral;
```
