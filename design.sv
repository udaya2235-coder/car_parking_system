// =============================
// SMART CAR PARKING SYSTEM
// ==============================

module parking_system (
    input  logic clk,
    input  logic rst,
    input  logic entry_sensor,
    input  logic exit_sensor,
    input  logic emergency_override,

    output logic [3:0] car_count,
    output logic full,
    output logic empty,
    output logic entry_gate_enable
);

    // Edge detection
    logic entry_d, exit_d;

    always_ff @(posedge clk) begin
        entry_d <= entry_sensor;
        exit_d  <= exit_sensor;
    end

    wire entry_pulse = entry_sensor & ~entry_d;
    wire exit_pulse  = exit_sensor  & ~exit_d;

    // Car counter
    always_ff @(posedge clk or posedge rst) begin
        if (rst)
            car_count <= 4'd0;

        else if (emergency_override)
            car_count <= 4'd0;

        else begin
            if (entry_pulse && !full)
                car_count <= car_count + 1;

            else if (exit_pulse && !empty)
                car_count <= car_count - 1;
        end
    end

    assign full  = (car_count == 4'd15);
    assign empty = (car_count == 4'd0);

    assign entry_gate_enable = !full;

endmodule