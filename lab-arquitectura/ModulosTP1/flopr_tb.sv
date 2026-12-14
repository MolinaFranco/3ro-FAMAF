module flopr_tb();
	parameter N=64;
	logic [N-1:0] d, q;
	logic clk;
	logic reset;
	
	logic [N-1:0] vectornum;
	logic [N-1:0] testvectors [9:0] = '{64'b0001,
													64'b0010,
													64'b0011,
													64'b0100,
													64'b0101,
													64'b0110,
													64'b1000,
													64'b1001,
													64'b1010,
													64'b1011};

 

	flopr #(N) dut(clk, reset, d, q);
	
	always begin
		clk = 0; #5; clk = 1; #5;
	end

 
	initial begin
			d = '0; reset = 1; vectornum = 0; #1;
			
			
			
	end
	
	always @(negedge clk)begin
		d = testvectors[vectornum];
		if (vectornum < 5) begin
			reset = 1;
		end
		if (vectornum >= 5) begin
			reset = 0;
		end
		
		#10;
	end
	
	always @(posedge clk) begin
		#1;
		if (vectornum < 5) begin
			if (q !== 0) $display("BF failed.");
			if (q == 0) $display("BF OK!!!");
		end
		if (vectornum >= 5) begin
			if (q !== testvectors[vectornum]) $display("AF failed.");
			if (q == testvectors[vectornum]) $display("AF OK!!!");
		end
		
		vectornum = vectornum + 1; 
		
		if(vectornum > 11) $stop;
		
	end

	
	
endmodule