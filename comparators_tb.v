`include "comparators.v"
module tb;
		reg [2:0]a,b;
		wire gt,ls,eq;
		threebitcomp dut (a,b,gt,ls,eq);
		initial begin
		repeat (10) begin
		{a,b}=$random;
		#3;
		$display ("a=%0d,b=%0d,gt=%0d,ls=%0d,eq=%0d",a,b,gt,ls,eq);
		end
		end
endmodule
