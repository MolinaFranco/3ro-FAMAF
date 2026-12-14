	// x0 = N
	// x1 = 1
	ADD x0, x0, #20
loop:
	STUR x0, [x0, #0]
	SUB x0, x1, x0
	CBZ x0, end	
	CBZ xzr, loop	
end:

infLoop:  
	
