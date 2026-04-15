`include "adders.v"
module tb;
		reg [3:0]a,b;
		wire [3:0]sum;
		wire carry;
		rca dut (a,b,sum,carry);
		initial begin
		repeat (10) begin
		{a,b}=$random;
		#3;
		$write ("a=%0b,b=%0b,sum=%0b,carry=%0b",a,b,sum,carry,$time);
		end
		end

endmodule 



//Key points 
==> $display it wont print at 0 sec and it will print in new line where $write cannot 
==> $monitor it will print at 0 sec but only once when ever the input changes the output will change same for $strobe 

