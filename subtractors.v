module hs (a,b,diff,borr);
		input a,b;
		output diff,borr;

		assign diff = a^b;
		assign borr = ~a&b;
endmodule

module fs (a,b,bin,diff,borr);
		input a,b,bin;
		output diff,borr;

		//assign diff = a^b^bin;
		//assign borr = ~a&b|~a&bin|b&bin;

		wire n0,y1;
		hs h0 (a, b, n0, n1);
		hs h1 (n0, bin, diff, borr);

		//wire y1,y2,y3,y4;
		//not s0 (a0,a);
		//not s1 (b0,b);
		//xor g0 (y1,a,b,n0);
		//xor g1 (diff,n0,bin);    //error occuring
		//and g2 (y2,y1,bin);
		//and g3 (y3,a0,bin);
		//and g4 (y4,a0,b);
		//or g5  (borr,y2,y3,y4);
		
endmodule

module ps (a,b,diff,borr);
		input [3:0]a,b;
		output [3:0]diff;
		output borr;
		wire [3:0]bout;

		hs h3 (a[0], b[0], diff[0], bout[0]);
		fs h4 (a[1], b[1], bout[0], diff[1], bout[1]);
		fs h5 (a[2], b[2], bout[1], diff[2], bout[2]);
		fs h6 (a[3], b[3], bout[2], diff[3], borr);
endmodule
