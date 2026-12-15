
# SWYNEX VLSI Internship – Task 03
## Digital Controller Testbench Simulation

### 1. Project Overview
This project implements and simulates a digital controller using Verilog HDL. A testbench verifies all 16 possible combinations of four binary input signals.

### 2. Input Signals
- reset
- enable
- input_a
- input_b

### 3. Output Signal
- expected_output

### 4. Boolean Logic

Y = (~reset) & enable & input_a & input_b

The output becomes HIGH only when reset is LOW and all other inputs are HIGH.

### 5. Tools Used
- Visual Studio Code
- Verilog HDL
- Icarus Verilog
- GTKWave

### 6. Simulation Results

| Parameter | Result |
|---|---:|
| Total test cases | 16 |
| Passed | 16 |
| Failed | 0 |
| Final status | PASS |

### 7. Verification
All 16 input combinations were tested against expected values from the supplied practice dataset.

Only T08 produced output 1. All other test cases produced output 0.

### 8. Evidence
- evidence/simulation-results.txt
- evidence/task03-waveform.png

### 9. Documentation
- documentation/assumptions.md
- documentation/design-decisions.md

### 10. Limitations
The logic is inferred from the supplied practice dataset. It is not verified against a formal hardware specification. No clock or sequential behavior was specified.

### 11. Conclusion
The digital controller passed all 16 test cases with zero failures. Simulation waveform evidence was generated using GTKWave.
