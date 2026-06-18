module EXMEMreg(
    input clk,
    // ex stage inputs
    input ex_branch, ex_memread, ex_memwrite, ex_regwrite, ex_memtoreg,
    input ex_aluzero,
    input [4:0] ex_regrd,
    input [63:0] ex_newpc, ex_aluresult, ex_rd2,

    // mem stage outputs
    output reg mem_branch, output reg mem_memread, output reg mem_memwrite, 
    output reg mem_regwrite, output reg mem_memtoreg,
    output reg mem_aluzero,
    output reg [4:0] mem_regrd,
    output reg [63:0] mem_newpc, output reg [63:0] mem_aluresult, output reg [63:0] mem_rd2
);

    initial begin
        mem_branch = 0; mem_memread = 0; mem_memwrite = 0;
        mem_regwrite = 0; mem_memtoreg = 0; mem_aluzero = 0;
        mem_regrd = 0; mem_newpc = 0; mem_aluresult = 0; mem_rd2 = 0;
    end

    always @(posedge clk) begin
        mem_branch <= ex_branch;
        mem_memread <= ex_memread;
        mem_memwrite <= ex_memwrite;
        mem_regwrite <= ex_regwrite;
        mem_memtoreg <= ex_memtoreg;
        mem_aluzero <= ex_aluzero;
        mem_regrd <= ex_regrd;
        mem_newpc <= ex_newpc;
        mem_aluresult <= ex_aluresult;
        mem_rd2 <= ex_rd2;
    end
endmodule