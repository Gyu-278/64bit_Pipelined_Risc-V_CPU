
module control_pipeline(opcode, ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, Branch, ALUOp);
	input [6:0] opcode;
	output ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, Branch;
	output [1:0] ALUOp;
	reg ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, Branch;
	reg [1:0] ALUOp;

	parameter R_FORMAT = 7'b0110011;
	parameter LD       = 7'b0000011;
	parameter SD       = 7'b0100011;
	parameter BEQ      = 7'b1100111;
	parameter ADDI     = 7'b0010011; // addi
	
	initial
		begin
        ALUSrc<=0;MemtoReg<=0;RegWrite<=0;MemRead<=0;MemWrite<=0;Branch<=0;ALUOp<=2'b00;
        end

	always @(opcode)
	begin
		// fill in the misisng code
		ALUSrc = 0; MemtoReg = 0; RegWrite = 0; 
		MemRead = 0; MemWrite = 0; Branch = 0; ALUOp = 2'b00;

		case (opcode)
			R_FORMAT: begin // R-type instructions 
                RegWrite = 1; 
                ALUOp = 2'b10;
            end
			LD: begin // Load Doubleword
					ALUSrc = 1; 
					MemtoReg = 1; 
					RegWrite = 1; 
               MemRead = 1;
               ALUOp = 2'b00;
            end
			SD: begin // Store Doubleword
					ALUSrc = 1; 
               MemWrite = 1;
               ALUOp = 2'b00;
				end
			BEQ: begin //Branch 
					Branch = 1; 
               ALUOp = 2'b01;
            end
			ADDI: begin // Add imme
					ALUSrc = 1;
               RegWrite = 1;
               ALUOp = 2'b00;
            end
			default: begin 
				RegWrite = 0;
            end
        endcase
		// fill in the misisng code
	end
endmodule

