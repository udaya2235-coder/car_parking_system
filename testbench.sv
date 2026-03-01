`timescale 1ns/1ps

module testbench;

    logic clk;
    logic rst;
    logic entry_sensor;
    logic exit_sensor;
    logic emergency_override;

    logic [3:0] car_count;
    logic full;
    logic empty;
    logic entry_gate_enable;

    // Instantiate DUT
    parking_system dut (
        .clk(clk),
        .rst(rst),
        .entry_sensor(entry_sensor),
        .exit_sensor(exit_sensor),
        .emergency_override(emergency_override),
        .car_count(car_count),
        .full(full),
        .empty(empty),
        .entry_gate_enable(entry_gate_enable)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        entry_sensor = 0;
        exit_sensor = 0;
        emergency_override = 0;

        // Dump waveform
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        #10 rst = 0;

        // ==========================
        // Test 1: Add 3 cars
        // ==========================
        repeat(3) begin
            #10 entry_sensor = 1;
            #10 entry_sensor = 0;
        end

        // ==========================
        // Test 2: Remove 1 car
        // ==========================
        #20 exit_sensor = 1;
        #10 exit_sensor = 0;

        // ==========================
        // Test 3: Fill to max
        // ==========================
        repeat(20) begin
            #10 entry_sensor = 1;
            #10 entry_sensor = 0;
        end

        // ==========================
        // Test 4: Emergency reset
        // ==========================
        #20 emergency_override = 1;
        #10 emergency_override = 0;

        #50 $finish;
    end

endmodule