module execute #(parameter N=64)
				 ( input logic AluSrc,
					input logic [3:0] AluControl,
					input logic [N-1:0] PC_E,
					input logic [N-1:0] signImm_E,
					input logic [N-1:0] readData1_E,
					input logic [N-1:0] readData2_E,

					
					output logic [N-1:0] PCBranch_E,
					output logic [N-1:0] aluResult_E,
					output logic [N-1:0] writeData_E,
					output logic zero_E
					);
					
					
				
	logic [N-1:0] sl2_out;
	logic [N-1:0] mux_out;
			
	sl2 #(N) SL2 (signImm_E,sl2_out);
	alu #(N) ALU (readData1_E, mux_out, AluControl, aluResult_E, zero_E);
	adder #(N) ADD (PC_E, sl2_out, PCBranch_E);
	mux2 #(N) MUX (readData2_E, signImm_E, AluSrc, mux_out);
	
	assign writeData_E = readData2_E;
	
endmodule
