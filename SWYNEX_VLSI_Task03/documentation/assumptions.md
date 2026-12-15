
# Task 03 – Assumptions and Limitations

## Project
Digital Controller – Testbench Simulation

## Assumptions

1. The controller has four binary inputs: reset, enable, input_a, and input_b.
2. Reset is assumed to be active-high.
3. The controller is treated as a combinational circuit because the supplied dataset does not specify a clock.
4. The expected output is inferred from the supplied practice dataset.
5. Output becomes 1 only when reset is 0 and enable, input_a, and input_b are all 1.
6. All 16 possible binary input combinations are tested.

## Design Decision

The Boolean expression used is:

Y = (~reset) & enable & input_a & input_b

## Validation

- Simulation tool: Icarus Verilog
- Total test cases: 16
- Passed: 16
- Failed: 0
- Result: SIMULATION PASSED

## Limitations

1. The design is based on the supplied practice dataset, not a formal hardware specification.
2. No clock, timing constraints, or sequential behavior were specified.
3. Simulation does not establish physical hardware performance.
