/*module  mux21 (i0,i1,sel,y);
		input i0,i1,sel;
		output y;

	//	assign y = (i0&~sel|i1&sel);

		and g1 (y1,~sel,i0);
	    and g2 (y2,sel,i1);
		or g3 (y,y1,y2);
endmodule

module mux41 (i0,i1,i2,i3,s1,s2,y3);
		input i0,i1,i2,i3,s1,s2;
		output y3;
		wire y0,y1;
		mux21 g1 (i0,i1,s1,y0);
		mux21 g2 (i2,i3,s1,y1);
		mux21 g3 (y0,y1,s2,y3);
endmodule

module mux81 (i0,i1,i2,i3,i4,i5,i6,i7,s0,s1,s2,s3,y7);
		input i0,i1,i2,i3,i4,i5,i6,i7,s0,s1,s2,s3;
		output y7;
		wire y5,y6;
		mux41 n1 (i0,i1,i2,i3,s0,s1,y5);
		mux41 n2 (i4,i5,i6,i7,s0,s1,y6);
		mux41 n3 (y5,y6,1'b0,1'b0,s2,s3,y7);

endmodule*/


module mux41 (i0,i1,i2,i3,s0,s1,y);
	input i0,i1,i2,i4,s0,s1;
	output reg y;

	always @(*) begin
		case(s0&s1)
			2'b00:y=i0;
			2'b01:y=i1;		//case statement
			2'b10:y=i2;
			2'b11:y=i3;
		endcase
	end

	always @(*)begin
		if (s0=1'b0&&s1=2'b00) y = i0;
		else (s0=1'b0&&s1=1'b1) y = i1;
		else (s0=1'b1&&s1=1'b0) y = i2;  //if else statement
		else if (s0=1'b1&&s1=1'b1) y = i3;
	end


endmodule
