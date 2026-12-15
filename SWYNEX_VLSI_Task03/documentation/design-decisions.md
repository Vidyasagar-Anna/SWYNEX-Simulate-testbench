
# Task 03 – Design Decisions

## 1. Project Overview
The project simulates a digital controller using Verilog HDL.

## 2. Input Signals
- reset
- enable
- input_a
- input_b

## 3. Output Signal
- expected_output

## 4. Logic Implementation

The Boolean expression is:

Y = (~reset) & enable & input_a & input_b

The output becomes HIGH only when:
- reset = 0
- enable = 1
- input_a = 1
- input_b = 1

## 5. Verification Approach

A Verilog testbench was developed to test all 16 possible combinations of the four binary inputs.

## 6. Simulation Results

- Total test cases: 16
- Passed: 16
- Failed: 0
- Simulation status: PASS

## 7. Tools Used
- Visual Studio Code
- Verilog HDL
- Icarus Verilog
- GTKWave

## 8. Conclusion

The digital controller passed all 16 simulation test cases. The waveform was also generated and captured as evidence.
