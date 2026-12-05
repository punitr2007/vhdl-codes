# Digital Circuits & Systems — Other End-Semester PYQs

> Extracted from `D:\Codes\Win_codes\Study-Material\04_Digital_Circuits_and_Systems_EAEPC305\downloaded_pyqs\End_Semester`  
> *(Excludes `End_Semester\EAEPC305\` and duplicate `2024_End_Semester_EAEPC08` / `EAEPC305_2024`, which are already covered in `Questions.md`.)*

## Table of Contents

1. [End-Semester Examination, July 2026 (`ECECC08 / ECECC305 / ICECC305 / VTECC305`)](#1-end-semester-examination-july-2026)
2. [End-Semester Examination, Nov.–Dec. 2025 (`ECECC305 / EIECC305 / ICECC305 / VTECC305` & `ECECC08 / EIECC08 / ICECC08`)](#2-end-semester-examination-novdec-2025)
3. [End-Semester Examination, Nov.–Dec. 2024 (`ECECC08 / EIECC08`, `ECECC305 / EIECC305 / ICECC305`, `EEECC08 / ICECC08`)](#3-end-semester-examination-novdec-2024)
4. [End-Semester Examination, April–May 2024 (`INECC01`)](#4-end-semester-examination-aprilmay-2024)
5. [End-Semester Examination, November 2023 (`ECECC08 / EIECC08` & `ICECC08 / EEECC08`)](#5-end-semester-examination-november-2023)
6. [B.E. End-Semester Examination, Nov. 2019 (`ITC07`)](#6-be-end-semester-examination-nov-2019)
7. [B.E. End-Semester Examination, Nov. 2018 (`ITC07`)](#7-be-end-semester-examination-nov-2018)
8. [Mid-Semester Examination, Sep. 2025 (`ECECC08 / EIECC08 / ICECC08` & `ECECC305 / EIECC305 / ICECC305 / VTECC305`)](#8-mid-semester-examination-sep-2025-found-in-end_semester-folder)

---

## 1. End-Semester Examination, July 2026

- **Course Code:** `ECECC08` / `ECECC305` / `ICECC305` / `VTECC305`
- **Course Title:** Digital Logic Systems (2nd Semester B.Tech.)
- **Max. Marks:** 50 | **Time:** 3:00 Hrs.
- **Source Files:** `2026_End_Semester_ECECC08_ECECC305_ICECC305_VTECC305_Digital_Circuits_and_Systems.pdf`, `copy1.pdf`, `copy2.pdf`

### **Q1 (Attempt any 2 parts — 5 Marks each, CO1)**
- **1(a):**
  - (i) Perform the following using 2's complement arithmetic: $(101101110)_2 - (110011011)_2$
  - (ii) Simplify using Boolean algebra: $F = (A + B')(A + C)(A' + B + C')$
- **1(b):**
  - (i) Minimize $F(A, B, C, D) = \sum m(0, 2, 5, 7, 8, 10, 13, 15) + d(1, 9)$ using K-map.
  - (ii) Implement the minimized expression using NAND and NOR logic gates.
- **1(c):**
  - (i) Represent $-91$ in 8-bit Sign-Magnitude, 1's Complement, and 2's Complement forms.
  - (ii) Add $(+53)$ and $(-91)$ using 8-bit 2's complement arithmetic and determine whether overflow occurs.

### **Q2 (Attempt any 2 parts — 5 Marks each, CO2)**
- **2(a):** Implement $F(A, B, C) = \sum m(1, 2, 5, 7)$ using a 3-to-8 decoder and an 8:1 Multiplexer.
- **2(b):** Design a 4-bit Magnitude Comparator and derive expressions for $A > B$, $A = B$, and $A < B$.
- **2(c):**
  - (i) A decimal-to-BCD encoder receives $D_8 = 1$. Find the BCD output.
  - (ii) For the input sequence $D_2, D_4, D_6, D_9$, determine the corresponding BCD outputs.

### **Q3 (Attempt any 2 parts — 5 Marks each, CO3)**
- **3(a):** Design a JK Flip-Flop using a D Flip-Flop by deriving the required input equation using a Karnaugh map, and draw the corresponding logic circuit.
- **3(b):** Explain the Master-Slave JK Flip-Flop and discuss how it eliminates race-around.
- **3(c):** Design a synchronous counter that follows the sequence $0 \rightarrow 1 \rightarrow 3 \rightarrow 7 \rightarrow 0$ using D flip-flops. Derive the input equations using Karnaugh maps and implement the circuit.

### **Q4 (Attempt any 2 parts — 5 Marks each, CO4)**
- **4(a):** Write a Verilog HDL code to implement a 1-to-8 demultiplexer using behavioural modelling. Explain its functionality.
- **4(b):** Write a Verilog HDL code to implement a 4-bit magnitude comparator and explain its functionality.
- **4(c):** Write a Verilog HDL code to implement a 4-bit ripple carry adder using structural modeling. Explain its operation.

### **Q5 (Attempt any 2 parts — 5 Marks each, CO5)**
- **5(a):** Discuss the performance parameters of a digital logic family, including fan-in, fan-out, propagation delay, noise margin, and power dissipation.
- **5(b):** Explain the operation and characteristics of the TTL logic family. Discuss its advantages and limitations.
- **5(c):** Explain the working principle of a Successive Approximation Register (SAR) ADC with the help of a block diagram.

---

## 2. End-Semester Examination, Nov.–Dec. 2025

- **Course Code:** `ECECC305 / EIECC305 / ICECC305 / VTECC305` (50 Marks, 5m/part) | `ECECC08 / EIECC08 / ICECC08` (Backlog/Old Scheme, 40 Marks, 4m/part)
- **Course Title:** Digital Circuits and Systems (3rd Semester B.Tech.)
- **Source Files:** `2025_End_Semester_ECECC305_EIECC305_VTECC305_Digital_Circuits_and_Systems.jpeg`, `2025_End_Semester_ECECC08_EIECC08_ICECC08_Digital_Circuits_and_Systems.pdf`, `ECECC08-EIECC08-ICECC08.pdf`, `ECECC305-EIECC305-ICECC305-VTECC305.pdf`

### **Q1 (Attempt any 2 parts, CO1)**
- **1(a):** *(4+1 = 5m / 3+1 = 4m)*
  - (i) Obtain the minimized expression for a combinational circuit for BCD to 2421 code conversion.
  - (ii) Implement it using NOR gates only.
- **1(b):** *(3+2 = 5m / 3+1 = 4m)*
  - (i) Write the truth table for Gray-to-BCD code conversion.
  - (ii) Design the corresponding circuit using $4 \times 1$ multiplexers and basic logic gates.
- **1(c):** *(5m / 4m)* Design a combinational logic circuit that detects the presence of any of the six illegal code groups in the $84(-2)(-1)$ code (used for the binary representation of digits 0 to 9) and provides a logic `'1'` output when any illegal code is detected. Implement the circuit using a decoder.

### **Q2 (Attempt any 2 parts, CO2)**
- **2(a):** *(2.5+2.5 = 5m / 2+2 = 4m)* Solve the following expression using K-map:
  $$F(A,B,C,D,E) = \sum m(1,3,4,7,8,9,12,15,17,19,23,24,25,28) + d(0,2,6,10,13,29,30)$$
  - (i) SOP form
  - (ii) POS form
- **2(b):** *(5m / 4m)* Design a combinational circuit to compare the magnitudes of two 2-bit numbers. Implement the designed magnitude comparator using a PROM of suitable size.
- **2(c):** *(5m / 4m)* Design a BCD Adder using 4-bit parallel adders. Explain its working with necessary logic diagrams.

### **Q3 (Attempt any 2 parts, CO3)**
- **3(a):** *(5m / 4m)* Using positive edge-triggered JK flip-flops, design a synchronous Mod-5 counter whose counting sequence is:
  $$110 \rightarrow 101 \rightarrow 001 \rightarrow 111 \rightarrow 011 \rightarrow 110$$
- **3(b):** *(5m / 4m)* Design a 4-bit register, incorporating 4 multiplexers and 4 positive edge-triggered D flip-flops, having the behavior specified below:

| Select Line $S_0$ | Select Line $S_1$ | Register Operation |
| :---: | :---: | :--- |
| `0` | `0` | Circular shift right |
| `0` | `1` | Hold |
| `1` | `0` | Synchronous reset |
| `1` | `1` | Complement content |

- **3(c):** *(5m / 4m)* Using negative edge-triggered S-R flip-flops, design a sequential circuit for the given 4-state Mealy State Diagram (`00`, `01`, `10`, `11`):
  - `00` $\xrightarrow{0/1}$ `00`, `00` $\xrightarrow{1/0}$ `11`
  - `01` $\xrightarrow{1/0}$ `00`, `01` $\xrightarrow{0/0}$ `10`
  - `10` $\xrightarrow{1/1}$ `11`, `10` $\xrightarrow{0/0}$ `01`
  - `11` $\xrightarrow{1/0}$ `01`, `11` $\xrightarrow{0/0}$ `10`

### **Q4 (Attempt any 2 parts, CO4)**
- **4(a):** *(5m / 4m)* Draw the gate-level implementation of $3 \times 8$ decoder using basic gates and write the Verilog (`305`) / VHDL (`08`) code for its implementation using structural modeling.
- **4(b):** *(5m / 4m)* Write a Verilog (`305`) / VHDL (`08`) module for a 3-bit asynchronous up-counter with asynchronous reset using behavioral modelling. Mention comments explaining the logic used alongside the code.
- **4(c):** *(5m / 4m)* Draw the state diagram and circuit of a 3-bit Johnson counter. Also write the Verilog (`305`) / VHDL (`08`) code for the counter.

### **Q5 (Attempt any 2 parts, CO5)**
- **5(a):** *(5m / 4m)* Explain the working of an R-2R ladder DAC with circuit diagram and derive the output voltage expression for the circuit.
- **5(b):** *(3+2 = 5m / 2+2 = 4m)*
  - (i) Draw the MOSFET-based circuit implementing $Y = \overline{A + B + \overline{C}}$ using the CMOS logic circuit family, and explain its functioning.
  - (ii) Explain the following terms related to logic families: Propagation Delay, Noise Margin, Power Dissipation, and Fan-out.
- **5(c):** *(5m / 4m)* Implement the circuit defined by $F_1 = \sum(0, 1, 3, 5)$ and $F_2 = \sum(3, 5, 7)$ using a PLA with 3 inputs and minimum product terms. Draw the PLA table and the circuit diagram.

---

## 3. End-Semester Examination, Nov.–Dec. 2024

- **Course Code:** `ECECC08 / EIECC08` (40 Marks, 4m/part) | `ECECC305 / EIECC305 / ICECC305` (50 Marks, 5m/part) | `EEECC08 / ICECC08` (50 Marks, 5m/part)
- **Course Title:** Digital Circuits and Systems (3rd Semester B.Tech.)
- **Source Files:** `2024_End_Semester_ECECC08_EIECC08_Digital_Circuits_and_Systems.pdf`, `2024_End_Semester_ECECC305_EIECC305_ICECC305_Digital_Circuits_and_Systems.pdf`, `2024_End_Semester_EEECC08_ICECC08_Digital_Circuits_and_Systems.pdf`

### **Q1 (Attempt any 2 parts, CO1)**
- **1(a):** Design a combinational logic circuit that detects the presence of any of the six illegal code groups in the Excess-3 code by providing a logic-1 output. Implement it by using NOR gates only.
- **1(b):** Design a circuit that multiplies two numbers of two bits each and implement using NAND gates only.
- **1(c):** Design a circuit that generates the 2's complement of a 4-bit number and implement using gates.

### **Q2 (Attempt any 2 parts, CO2)**
- **2(a):** Using the Quine-McCluskey (Tabulation) method, minimize the function given below having don't-care terms:
  $$f(w, x, y, z) = \sum m(1, 3, 9, 11, 12, 13) + d(2, 10, 14, 15)$$
- **2(b):** Design a circuit that converts BCD code to 2421 code and implement it by using a suitable size Decoder and OR/NOR gates.
- **2(c):** Implement the following functions using a cost-efficient PLA assuming both true and complementary form are available at the output. Draw PLA table:
  - $F_1(A, B, C, D) = \sum m(0, 1, 2, 3, 6, 7)$
  - $F_2(A, B, C, D) = \sum m(0, 1, 2, 3, 8, 9)$
  - $F_3(A, B, C, D) = \sum m(0, 1, 6, 7, 14, 15)$

### **Q3 (Attempt any 2 parts, CO3)**
- **3(a):** Using a positive edge-triggered JK Flip-Flop, design a synchronous Mod-5 counter whose counting sequence is:
  $$110 \rightarrow 101 \rightarrow 111 \rightarrow 001 \rightarrow 011 \rightarrow 110$$
- **3(b):** Convert a positive edge-triggered T flip-flop into a positive edge-triggered S-R flip-flop.
- **3(c):** Differentiate between Ring counter and Johnson counter. Give their applications.

### **Q4 (Attempt any 2 parts, CO4)**
> *Note: `ECECC08 / EIECC08 / EEECC08` ask **VHDL**; `ECECC305 / EIECC305 / ICECC305` ask **Verilog**.*
- **4(a):** Write VHDL / Verilog code for the circuit that adds two numbers of 4 bits each.
- **4(b):** Write a VHDL / Verilog code for a 4-bit UP counter, having clear and preset inputs, and implemented using positive edge-triggered J-K flip-flop.
- **4(c):** Write a VHDL / Verilog code to implement a $3 \times 8$ Decoder.

### **Q5 (Attempt any 2 parts, CO5 / CO1)**
- **5(a):** Draw and explain in detail the NAND and NOR gates fabricated using CMOS logic family.
- **5(b):**
  - *(In `ECECC08 / EEECC08`):* Explain in detail ROM and PLA.
  - *(In `ECECC305`):* Explain with the help of a diagram the R-2R ladder Digital to Analog Converter.
- **5(c):** What is meant by PLD? Draw and explain the basic architecture of CPLD and FPGA.

---

## 4. End-Semester Examination, April–May 2024

- **Course Code:** `INECC01` | **Course Title:** Digital Circuits & Systems (2nd Semester Backlog)
- **Max. Marks:** 40 | **Time:** 3:00 Hrs.
- **Source File:** `2024_End_Semester_INECC01_Digital_Circuits_and_Systems.pdf`

### **Q1 (Attempt any 2 parts — 4 Marks each, CO1)**
- **1(a):** Express $F = xy + xz$ in a product of maxterms form.
- **1(b):** Minimize the following expression using K-Map and realize with NOR gates only:
  $$F(A, B, C, D) = \sum(1, 2, 3, 10, 11, 13, 14, 15) + d(0, 12)$$
- **1(c):** Represent $-15$ in signed binary form, 1's complement, and 2's complement form. Use 8-bit representation.

### **Q2 (Attempt any 2 parts — 4 Marks each, CO2)**
- **2(a):** Derive the logic expression for a 2-bit magnitude comparator.
- **2(b):** With a neat design procedure, explain the implementation of a $4 \times 1$ multiplexer with gate-level diagram.
- **2(c):** Write a VHDL code for full adder in behavioural style modelling.

### **Q3 (Attempt any 2 parts — 4 Marks each, CO3)**
- **3(a):** Explain the following parameters: (i) Fan out, (ii) Propagation delay, (iii) Noise margin, (iv) Figure of Merit.
- **3(b):** Draw the circuit diagram for a 2-input NAND gate in (i) TTL logic family and (ii) CMOS logic family.
- **3(c):** Implement $F = AB + CD$ using CMOS logic family.

### **Q4 (Attempt any 2 parts — 4 Marks each, CO4)**
- **4(a):** Derive the characteristic equation for a JK flip-flop.
- **4(b):** Differentiate between synchronous and asynchronous counters.
- **4(c):** Draw logic diagram and explain the operation of various shift registers viz. SISO, SIPO, PIPO.

### **Q5 (Attempt any 2 parts — 4 Marks each, CO5)**
- **5(a):** Design a `110` Mealy sequence detector using D flip-flops.
- **5(b):** Differentiate between FPGAs and CPLDs.
- **5(c):** Write a short note on testing and testability of digital logic circuits.

---

## 5. End-Semester Examination, November 2023

- **Course Code:** `ECECC08 / EIECC08` (40 Marks, 4m/part) | `ICECC08 / EEECC08` (50 Marks, 5m/part)
- **Course Title:** Digital Circuits and Systems (3rd Semester B.Tech.)
- **Source Files:** `2023_End_Semester_ECECC08_EIECC08_Digital_Circuits_and_Systems.pdf`, `2023_End_Semester_EEECC08_ICECC08_Digital_Circuits_and_Systems.pdf`, `ECECC08_EIECC08_2023.pdf`

### **Q1 (Attempt any 2 parts)**
- **1(a):** Design a combinational logic circuit that detects the presence of any of the six illegal code groups in the 2421 code by providing a logic-1 output. Implement it by using NOR gates only.
- **1(b):** Explain the following parameters: (i) Figure of merit, (ii) Fan-in, (iii) Power supply requirements, (iv) Noise Margin.
- **1(c):** Draw the circuit diagram for a CMOS circuit that realizes the Boolean expression:
  $$f(w, x, y, z) = [(w + x)\overline{y} + \overline{y}\overline{z}]$$

### **Q2 (Attempt any 2 parts)**
- **2(a):** Using the Quine-McCluskey (Tabulation) method, minimize the function given below having don't-care terms:
  $$f(w, x, y, z) = \sum m(1, 5, 6, 12, 13, 14) + d(0, 2, 4)$$
- **2(b):** Design a multiplier circuit which multiplies two numbers of 2 bits each. Implement it by using a suitable size decoder and OR/NOR gates.
- **2(c):** Implement the function using a MUX of size $4 \times 1$ and external gates:
  $$F(a, b, c, d) = a\overline{b} + acd + b\overline{c} + d$$

### **Q3 (Attempt any 2 parts)**
- **3(a):** Design a register, incorporating four multiplexers and four positive edge-triggered D flip-flops, having the behavior specified by Table 1:

| $S_1$ | $S_2$ | Register Operation |
| :---: | :---: | :--- |
| `0` | `0` | Hold |
| `0` | `1` | Synchronous preset |
| `1` | `0` | Complement contents |
| `1` | `1` | Parallel input |

- **3(b):** Using a positive edge-triggered J-K flip-flop, design a synchronous Mod-5 counter whose counting sequence is:
  $$001 \rightarrow 000 \rightarrow 011 \rightarrow 111 \rightarrow 100 \rightarrow 001$$
- **3(c):** Write short notes on Mealy and Moore sequential models.

### **Q4 (Attempt any 2 parts, CO4)**
- **4(a):** Write VHDL code for the circuit that compares two numbers of 4 bits each.
- **4(b):** Write a VHDL code for a 4-bit UP/DOWN counter having clear and preset inputs.
- **4(c):** Write a VHDL code to implement $4 \times 1$ MUX using (i) behavioral and (ii) dataflow modeling.

### **Q5 (Attempt any 2 parts, CO5)**
- **5(a):** Design an adder that adds two numbers of two bits each and implement it by using PLA having both true and complemented outputs. Use the PLA of minimal number of product terms and draw the PLA table.
- **5(b):** Explain in brief ALU.
- **5(c):** Write a VHDL code for PWM Generator with Variable Duty Cycle.

---

## 6. B.E. End-Semester Examination, Nov. 2019

- **Course Code:** `ITC07` | **Course Title:** Digital Circuits & Systems (3rd Semester IT)
- **Max. Marks:** 40 (Attempt all 8 questions — 5 Marks each) | **Time:** 3:00 Hrs.
- **Source File:** `2019_End_Semester_EAEPC305_Digital_Circuits_and_Systems.pdf`

1. **Q1:** Design a 1-digit LCD display that displays the decimal equivalent of Excess-3 codes. *(5m)*
2. **Q2:** Write short notes on the following: (a) SRAM and DRAM memory, (b) ECL and CMOS technology. *(5m)*
3. **Q3:** Design NAND gate implementation of $F = A'B'D + C'DB + A'BD + AC'D + ABCD$ in its reduced form. Also, represent it into the standard POS. *(5m)*
4. **Q4:** Design a 4-bit universal shift register with the following function table: *(5m)*

| $S_1$ | $S_0$ | Function |
| :---: | :---: | :--- |
| `0` | `0` | No Change |
| `0` | `1` | Right Shift |
| `1` | `0` | Left Shift |
| `1` | `1` | Parallel Load |

5. **Q5:** Design a MOD-13 synchronous UP counter with synchronous reset using D flip-flops. *(5m)*
6. **Q6:** Design a sequence detector for the sequence `0101` and implement its hardware equivalent by using T flip-flops. *(5m)*
7. **Q7:** Implement $F = \sum m(2, 3, 4, 5, 6, 8, 10, 12, 15)$ using an $8 \times 1$ multiplexer. *(5m)*
8. **Q8:** Explain the functioning of dual slope ADC converter. *(5m)*

---

## 7. B.E. End-Semester Examination, Nov. 2018

- **Course Code:** `ITC07` | **Course Title:** Digital Circuits and Systems (3rd Semester IT)
- **Max. Marks:** 40 (Attempt ANY EIGHT questions — 5 Marks each) | **Time:** 3:00 Hrs.
- **Source File:** `2018_End_Semester_EAEPC305_Digital_Circuits_and_Systems.pdf`

1. **Q1:** Identify the prime and essential prime implicants for $S = f(A, B, C, D, E) = \prod M(5, 7, 8, 21, 23, 26, 30) \cdot D(10, 14, 24, 28)$ and simplify it using Quine-McCluskey (Tabulation method). *(5m)*
2. **Q2:** Design a combinational circuit to find the 9's complement of a BCD number and implement the circuit using $8 \times 1$ Mux. *(5m)*
3. **Q3:**
   - (a) An $8 \times 1$ mux has inputs $A, B, C$ connected to selection inputs $S_2, S_1, S_0$ respectively. Determine the Boolean function implemented for: *(3m)*
     - (i) $I_0 = I_4 = D$; $I_1 = I_2 = I_6 = 0$; $I_3 = I_5 = 1$; $I_7 = D'$
     - (ii) $I_0 = I_6 = 1$; $I_3 = I_7 = 1$; $I_1 = I_2 = D$; $I_4 = I_5 = D'$
   - (b) Implement $8 \times 1$ Mux with two $4 \times 1$ multiplexers. Use external gates if necessary. *(2m)*
4. **Q4:**
   - (a) Draw the circuit of a positive edge-triggered J-K flip-flop and explain its operation with the help of truth table. How is the race-around condition eliminated? *(3m)*
   - (b) Convert J-K flip-flop to S-R flip-flop. *(2m)*
5. **Q5:**
   - (a) With the help of suitable neat diagram explain the functioning of a TTL gate with totem pole output configuration. How is propagation delay reduced by this configuration? *(3m)*
   - (b) Explain: (i) Propagation Delay, (ii) Noise Margin, (iii) Fan-out, (iv) Power dissipation. *(2m)*
6. **Q6:** Design a register incorporating 4 multiplexers and 4 positive edge-triggered D flip-flops with behavior: *(5m)*

| $S_0$ | $S_1$ | Register Operation |
| :---: | :---: | :--- |
| `0` | `0` | Circular shift right |
| `0` | `1` | Hold |
| `1` | `0` | Synchronous Reset |
| `1` | `1` | Complement Content |

7. **Q7:** Using a positive edge-triggered AB flip-flop, design a synchronous Mod-5 counter whose counting sequence is $110 \rightarrow 101 \rightarrow 001 \rightarrow 111 \rightarrow 011 \rightarrow 110$, such that any invalid state returns to `111`. *(5m)*
8. **Q8:** Explain with diagram the dual slope A/D Converter. Convert $6.2\text{ V}$ into 4-bit binary data and mention the time taken to convert it if clock period is $5\text{ ns}$. *(3+2 = 5m)*
9. **Q9:** Draw an ASM chart, state diagram and state table for the given circuit (Fig. 1), and show its implementation using T-FF and Mux. *(3+2 = 5m)*
10. **Q10:** (a) Describe the principle of Astable multivibrator implemented using gates *(3m)*. (b) Explain the basic static RAM cell and dynamic RAM cell *(2m)*.

---

## 8. Mid-Semester Examination, Sep. 2025 *(Found in `End_Semester` folder)*

- **Course Code:** `ECECC08 / EIECC08 / ICECC08` (15 Marks, 1.5+1.5 per Q) | `ECECC305 / EIECC305 / ICECC305 / VTECC305` (20 Marks, 2+2 per Q)
- **Course Title:** Digital Circuits and Systems (3rd Semester B.Tech.)
- **Source Files:** `ECECC08_EIECC08_ICECC08.pdf`, `ECECC305_EIECC305_ICECC305_VTECC305.pdf`

1. **Q1:**
   - (a) If $(10W1Z)_2 \times (15)_{10} = (Y01011001)_2$, find the values of $W, Y,$ and $Z$.
   - (b) Solve using K-map and provide the answer in POS form: $F = \sum m(0, 1, 3, 4, 6, 8, 9, 10) + d(5, 7, 12, 13, 14, 15)$.
2. **Q2:**
   - (a) Write the complete table to simplify $F(w, x, y, z) = \sum(0, 1, 2, 8, 10, 11, 14, 15)$ using the Quine-McCluskey (Tabulation) method.
   - (b) Draw its prime implicant chart and give the simplified expression of $F$.
3. **Q3:**
   - (a) Write the truth table for all the outputs of a combinational circuit that generates 1's complement of BCD code.
   - (b) Find the expression for $X$ in the two cascaded $4 \times 1$ MUXes:
     - First $4 \times 1$ MUX ($S_1=A, S_0=B$): $I_0=0, I_1=1, I_2=1, I_3=0 \rightarrow Y$
     - Second $4 \times 1$ MUX ($S_1=Y, S_0=C$): $I_0=0, I_1=1, I_2=1, I_3=0 \rightarrow X$
4. **Q4:**
   - (a) Give the simplified expressions for all possible outputs of a circuit performing $f = x + y - z$, where $x, y, z$ are three single-bit inputs.
   - (b) Design $f = \sum(0, 1, 4, 5, 6)$ using a complemented $3 \times 8$ decoder and basic gates with minimum hardware.
5. **Q5:** Convert a negative edge-triggered D flip-flop into a negative edge-triggered JK flip-flop: (a) Write the required conversion table, (b) Find the required expressions and draw the complete circuit.
