`include "multiplexer.v"
/*module tb;
	reg i0,i1,sel;
	wire y;
	mux21 dut (i0,i1,sel,y);
	initial begin
	repeat (10) begin
	{i0,i1,sel}=$random;
	#30;
	$display ("i0=%0d,i1=%0d,sel=%0d,y=%0d",i0,i1,sel,y);
	end
	end
endmodule
*/
module tb;
	reg i0,i1,i2,i3,i4,i5,i6,i7,s0,s1,s2,s3;
	wire y7;
	mux81 dut (i0,i1,i2,i3,i4,i5,i6,i7,s0,s1,s2,s3,y7);
	initial begin
	repeat (10) begin
	{i0,i1,i2,i3,i4,i5,i6,i7,s0,s1,s2,s3}=$random;
	#30;
	$display ("i0=%0d,i1=%0d,i2=%0d,i3=%0d,i4=%0d,i5=%0d,i6=%0d,i7=%0d,s0=%0d,s1=%0d,s2=%0d,s3=%0d,y7=%0d",i0,i1,i2,i3,i4,i5,i6,i7,s0,s1,s2,s3,y7);
	end
	end
endmodule
