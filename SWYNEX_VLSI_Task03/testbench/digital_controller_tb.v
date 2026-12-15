
`timescale 1ns/1ps

module digital_controller_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire expected_output;

    reg expected;
    integer i;
    integer passed;
    integer failed;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .expected_output(expected_output)
    );

    initial begin

        $dumpfile("simulation/controller.vcd");
        $dumpvars(0, digital_controller_tb);

        passed = 0;
        failed = 0;

        $display("================================");
        $display("TASK 03 - DIGITAL CONTROLLER");
        $display("16 TEST CASES");
        $display("================================");

        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b} = i;

            // Independent expected values from supplied CSV
            if (i == 7)
                expected = 1'b1;
            else
                expected = 1'b0;

            #10;

            if (expected_output === expected) begin
                passed = passed + 1;
                $display("T%02d: PASS | Inputs=%b%b%b%b | Expected=%b | Actual=%b",
                    i + 1, reset, enable, input_a, input_b,
                    expected, expected_output);
            end
            else begin
                failed = failed + 1;
                $display("T%02d: FAIL | Inputs=%b%b%b%b | Expected=%b | Actual=%b",
                    i + 1, reset, enable, input_a, input_b,
                    expected, expected_output);
            end

        end

        $display("================================");
        $display("TOTAL PASSED: %0d", passed);
        $display("TOTAL FAILED: %0d", failed);

        if (failed == 0)
            $display("FINAL RESULT: SIMULATION PASSED");
        else
            $display("FINAL RESULT: SIMULATION FAILED");

        $display("================================");

        $finish;

    end

endmodule
