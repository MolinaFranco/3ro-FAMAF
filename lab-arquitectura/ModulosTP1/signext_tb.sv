module signext_tb();
	logic[31:0] a;
	logic[63:0] y;
	
	logic [10:0] vectornum;
	logic [31:0] testvectors [6:0] = '{{11'b111_1100_0010,9'd7,12'b00_01001_10110},
												  {11'b111_1100_0000,9'd7,12'b00_01001_10110},
												  {8'b101_1010_0,19'd7,5'b10110},
												  0,
												  {11'b111_1100_0010,9'd256,12'b00_01001_10110},
												  {11'b111_1100_0000,9'd256,12'b00_01001_10110},
												  {8'b101_1010_0,19'd262144,5'b10110}
												 };
												  
	logic [63:0] resultvectors [6:0] = {	{{55{1'b0}},{9'd7}},
														{{55{1'b0}},{9'd7}},
														{{45{1'b0}},{19'd7}},
														{64{1'b0}},
														{{55{1'b1}},{9'd256}},
														{{55{1'b1}},{9'd256}},
														{{45{1'b1}},{19'd262144}}
													};


	signext dut(a, y);
	
	initial begin
		vectornum = 0;
	end
	
 
	always begin
		#1;
		
		a = testvectors[vectornum];#1;
		
		if (y !== resultvectors[vectornum]) $display("failed.");
		if (y == resultvectors[vectornum]) $display("OK!!!");
		if (y == 0) $display("Cero!!! ", y , testvectors[vectornum]);
		
		vectornum = vectornum + 1;
		if(vectornum >= 7) $stop;
		
		#10;
	end

	
	
endmodule