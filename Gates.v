/*module gates (a,b,y);
		input a,b;
		output y;
		//assign y = (a&b);
		//and g2 (y,a,b);

		//assign y = (a|b);
		//or g1 (y,a,b);
		
		//assign y = ~a;
		not g1 (y,n)
endmodule*/


module basic_gates (a,b,y);
	input a,b;
	output y;

	//assign y = (a&b);
	//assign y = (a|b);
	//assign y = (~a);
	//assign y = ~(a&b);
	//assign y = ~(a|b);
	//assign y = (~a&b|a&~b);
	assign y = (~a&~b|a&b);

endmodule
