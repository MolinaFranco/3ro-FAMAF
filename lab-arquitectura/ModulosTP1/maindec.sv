module maindec ( input logic [10:0]Op,
						output logic Reg2Loc,
						output logic ALUSrc,
						output logic MemtoReg,
						output logic RegWrite,
						output logic MemRead,
						output logic MemWrite,
						output logic Branch,
						output logic [1:0] ALUOp);
						
logic [8:0] result = '{default: '0};

always_comb begin 
	casez (Op)
		// LDUR
		11'b111_1100_0010 : result = 9'b0111100_00;
		// STUR
		11'b111_1100_0000 : result = 9'b1100010_00;
		// CBZ
      11'b101_1010_0??? : result = 9'b1000001_01;
		// R-format
		11'b100_0101_?000 : result = 9'b0001000_10;
		// SUB
		11'b110_0101_1000 : result = 9'b0001000_10;
		// ORR
		11'b101_0101_0000 : result = 9'b0001000_10;
		default : result = 0;
	endcase
  
	Reg2Loc <= result[8];
	ALUSrc <= result[7];
	MemtoReg <= result[6];
	RegWrite <= result[5];
	MemRead <= result[4];
	MemWrite <= result[3];
	Branch <= result[2];
	ALUOp <= result[1:0];
	
end		
endmodule 