module ForwardingUnit(ID_EXRS1, IDEXRS2, EX_MEMRd, MEM_WBRd,
						EX_MEMRegWrite, MEM_WBRegWrite,
						ForwardA, ForwardB);
						
	input [4:0] ID_EXRS1, IDEXRS2, EX_MEMRd, MEM_WBRd;
	input EX_MEMRegWrite, MEM_WBRegWrite;
	
	output [1:0] ForwardA, ForwardB;
	
		//decide whether the register declarations are needed
	reg [1:0] ForwardA, ForwardB;
	
	// fill in the missing code
  always @(*)
	begin
	    ForwardA = 2'b00;  // no hazard
		 ForwardB = 2'b00;  
		 
		if (EX_MEMRegWrite && EX_MEMRd != 5'd0 && EX_MEMRd == ID_EXRS1)
            ForwardA = 2'b10; 
		if (EX_MEMRegWrite && EX_MEMRd != 5'd0 && EX_MEMRd == IDEXRS2)
				ForwardB = 2'b10;
		if (MEM_WBRegWrite && MEM_WBRd != 5'd0 && ForwardA != 2'b10 && MEM_WBRd == ID_EXRS1)
				ForwardA = 2'b01;
      if (MEM_WBRegWrite && MEM_WBRd != 5'd0 && ForwardB != 2'b10 && MEM_WBRd == IDEXRS2)
            ForwardB = 2'b01;
				
	end
endmodule