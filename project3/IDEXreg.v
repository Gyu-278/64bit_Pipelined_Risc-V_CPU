module IDEXreg (
    input clk,
    // ID Stage Inputs
    input [1:0] id_alu_op,
    input id_alu_src, id_branch, id_mem_rd, id_mem_wr, id_reg_wr, id_mem2reg,
    input [63:0] id_data1, id_data2, id_imm_val, id_curr_pc,
    input [4:0] id_rs1_idx, id_rs2_idx, id_rd_idx,
    input id_f7_bit,
    input [2:0] id_f3_bits,

    // EX Stage Outputs
    output reg [1:0] ex_alu_op,
    output reg ex_alu_src, ex_branch, ex_mem_rd, ex_mem_wr, ex_reg_wr, ex_mem2reg,
    output reg [63:0] ex_data1, ex_data2, ex_imm_val, ex_curr_pc,
    output reg [4:0] ex_rs1_idx, ex_rs2_idx, ex_rd_idx,
    output reg ex_f7_bit,
    output reg [2:0] ex_f3_bits
);

    initial begin
        ex_alu_op = 0; ex_alu_src = 0; ex_branch = 0;
        ex_mem_rd = 0; ex_mem_wr = 0; ex_reg_wr = 0; ex_mem2reg = 0;
        ex_data1 = 0; ex_data2 = 0; ex_imm_val = 0; ex_curr_pc = 0;
        ex_rs1_idx = 0; ex_rs2_idx = 0; ex_rd_idx = 0;
        ex_f7_bit = 0; ex_f3_bits = 0;
    end

    always @(posedge clk) begin
        ex_alu_op   <= id_alu_op;
        ex_alu_src  <= id_alu_src;
        ex_branch   <= id_branch;
        ex_mem_rd   <= id_mem_rd;
        ex_mem_wr   <= id_mem_wr;
        ex_reg_wr   <= id_reg_wr;
        ex_mem2reg  <= id_mem2reg;
        
        ex_data1    <= id_data1;
        ex_data2    <= id_data2;
        ex_imm_val  <= id_imm_val;
        ex_curr_pc  <= id_curr_pc;
        
        ex_rs1_idx  <= id_rs1_idx;
        ex_rs2_idx  <= id_rs2_idx;
        ex_rd_idx   <= id_rd_idx;
        
        ex_f7_bit   <= id_f7_bit;
        ex_f3_bits  <= id_f3_bits;
    end
endmodule