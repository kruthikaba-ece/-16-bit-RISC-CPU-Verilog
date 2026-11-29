module risc_cpu(input clk, rst, output reg [15:0] result_out);
    reg [15:0] pc, instr;
    reg [15:0] instr_mem [0:15];
    reg [15:0] reg_file [0:7];
    reg [15:0] data_mem [0:15];
    wire [3:0] opcode = instr[15:12];
    wire [2:0] rd = instr[11:9];
    wire [2:0] rs1 = instr[8:6];
    wire [2:0] rs2 = instr[5:3];

    initial begin
        // Program: R1=5, R2=3, R3=R1+R2=8
        reg_file[1]=5; reg_file[2]=3;
        instr_mem[0]=16'b0000_011_001_010_000; // ADD R3,R1,R2
        instr_mem[1]=16'b0001_100_001_010_000; // SUB R4,R1,R2
    end

    always @(posedge clk or posedge rst) begin
        if(rst) begin pc<=0; result_out<=0; end
        else begin
            instr = instr_mem[pc];
            case(opcode)
                4'b0000: result_out <= reg_file[rs1] + reg_file[rs2];
                4'b0001: result_out <= reg_file[rs1] - reg_file[rs2];
                4'b0010: result_out <= reg_file[rs1] & reg_file[rs2];
                4'b0011: result_out <= reg_file[rs1] | reg_file[rs2];
                default: result_out <= 0;
            endcase
            reg_file[rd] <= result_out;
            pc <= pc + 1;
        end
    end
endmodule
