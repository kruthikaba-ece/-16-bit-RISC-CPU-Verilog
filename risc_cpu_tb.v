`timescale 1ns/1ps
module risc_cpu_tb;
    reg clk, rst; wire [15:0] result_out;
    risc_cpu dut(.clk(clk), .rst(rst), .result_out(result_out));
    always #5 clk = ~clk;
    initial begin
        $dumpfile("dump.vcd"); $dumpvars(0, risc_cpu_tb);
        clk=0; rst=1; #10 rst=0;
        #50; $display("ADD Result = %d (Expected 8)", result_out);
        #10; $display("SUB Result = %d (Expected 2)", result_out);
        $finish;
    end
endmodule
