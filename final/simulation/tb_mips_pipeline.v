`timescale 1 ps/ 1 ps

module tb_mips_pipeline;
    reg         clk;
    reg         reset;

    wire        STALL_out;
    wire [31:0] ALU_out;
    wire [31:0] instr_out;
    wire [31:0] PC_out;
    wire [31:0] WB_data_out;

    MIPS_PIPELINE uut (
        .STALL_out   (STALL_out),
        .clk         (clk),
        .reset       (reset),
        .ALU_out     (ALU_out),
        .instr_out   (instr_out),
        .PC_out      (PC_out),
        .WB_data_out (WB_data_out)
    );

    integer cycle;

    // 20ns clock period (20000 ps)
    initial clk = 1'b0;
    always #10000 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_mips_pipeline);

        reset = 1'b1;
        repeat (2) @(posedge clk);
        #1000;
        reset = 1'b0;

        $display("Cyc | PC_out   | instr_out | ALU_out  | WB_data  | STL");
        $display("----+----------+-----------+----------+----------+----");

        for (cycle = 1; cycle <= 55; cycle = cycle + 1) begin
            @(posedge clk);
            #2000;
            $display("%3d | %08h | %08h  | %08h | %08h |  %b",
                     cycle, PC_out, instr_out, ALU_out, WB_data_out, STALL_out);
        end

        $finish;
    end
endmodule
