module onebitcomp (a,b,gt,ls,eq);
		input a,b;
		output gt,ls,eq;

		assign gt = (a&~b);
		assign ls = (~a&b);
		assign eq = ~(a^b);
endmodule 

module twobitcomp (a,b,gt,ls,eq);
		input [1:0]a,b;
		output gt,ls,eq;
		wire gt0,gt1,ls0,ls1,eq0,eq1,n1,n2;
		onebitcomp g0  (.a(a[0]),.b(b[0]),.gt(gt0),.ls(ls0),.eq(eq0));
		onebitcomp g1  (.a(a[1]),.b(b[1]),.gt(gt1),.ls(ls1),.eq(eq1));
		//and g2 (n1,gt0,eq1);
		//or  g3 (gt,n1,gt1);
		//and g4 (n2,ls0,eq1);
		//or  g5 (ls,n2,ls1);
		//and g6 (eq,eq0,eq1);
		assign gt = gt1|(eq1&gt0);
		assign eq = eq1&eq0;
		assign ls = ls1|(eq1&ls0);
endmodule

module threebitcomp (a,b,gt,ls,eq);
		parameter N = 3;
		input [N-1:0]a,b;
		output gt,ls,eq;
		wire [N-1:0]g,e,l;
		genvar i;
		for (i=0; i<= N-1;i=i+1)begin
			onebitcomp g0  (.a(a[i]),.b(b[i]),.gt(g[i]),.ls(l[i]),.eq(e[i]));
		end
	//	onebitcomp g0  (.a(a[0]),.b(b[0]),.gt(gt0),.ls(ls0),.eq(eq0));
	//	onebitcomp g1  (.a(a[1]),.b(b[1]),.gt(gt1),.ls(ls1),.eq(eq1));
	//	onebitcomp g2  (.a(a[2]),.b(b[2]),.gt(gt2),.ls(ls2),.eq(eq2));
		assign gt = g[2]|(e[2]&g[1])|(e[2]&e[1]&g[0]);
		assign eq = e[2]&e[1]&e[0];
		assign ls = l[2]|(e[2]&l[1])|(e[2]&e[1]&l[0]);
endmodule



