`include "Gates.v"
module tb;
	reg a,b;
	wire y;
	basic_gates dut (.a(a),.b(b),.y(y));
	initial begin
	repeat(10) begin
	{a,b}=$random;
	#5;
	$display ("a=%0d,b=%0d,y=%0d",a,b,y);
	end
	end
endmodule

