`include "subtractors.v"
module tb;
	reg [3:0]a,b;
	wire [3:0]diff;
	wire borr;
	ps dut (a,b,diff,borr);
	initial begin
	repeat (10)begin
	a=$random;
	b=$random;
	#3;
	$display ("a=%0b,b=%0b,diff=%0b,borr=%0b",a,b,diff,borr);
	end
	end
endmodule
