module ha (a,b,sum,carry);
		input a,b;
		output sum,carry;

		assign sum=a^b; 
		assign carry=a&b;
endmodule

module fa (a,b,cin,sum,carry);
		input a,b,cin;
		output sum,carry;

	   assign sum = a^b^cin;
	   assign carry = a&b|b&cin|cin&a;
	//	wire y0,y1;
		//halfadd g0 (.a(a),.b(b),.sum(y0),.carry(y1));
		//halfadd g1 (.a(y0),.b(cin),.sum(sum),.carry(carry));

	//	always@(.*)begin
	//	 sum = a^b^cin;
	//	 carry= a&b|b&cin|cin&a;
	//	end
endmodule


module rca (a,b,sum,carry);
		input [3:0]a,b;
		output [3:0]sum;
		output carry;
		wire [3:0]c;
		ha g2 (.a(a[0]),.b(b[0]),.sum(sum[0]),.carry(c[0]));
		fa g3 (.a(a[1]),.b(b[1]),.cin(c[0]),.sum(sum[1]),.carry(c[1]));
		fa g4 (.a(a[2]),.b(b[2]),.cin(c[1]),.sum(sum[2]),.carry(c[2]));
		fa g5 (.a(a[3]),.b(b[3]),.cin(c[2]),.sum(sum[3]),.carry(carry));

endmodule

