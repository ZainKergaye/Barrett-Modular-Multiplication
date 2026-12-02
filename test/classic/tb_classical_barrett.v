module tb_classical_barrett; 

	wire [12:0] a; 
	wire [12:0] b; 
	wire [12:0] result;

	classical_barrett_bmm #(
		.K(13), 
		.Q(7681), 
		.MU(8736)
	) dut (
		.a(a), 
		.b(b), 
		.result(result)
	);

	initial begin 
		a = 13'd1467; 
		b = 13'd2489; 

		#1; 

		$display("a      = %d", a);
		$display("b      = %d", b);
		$display("result = %d", result);

		if (result == 13'd2888)
			$display("PASS");
		else
			$display("FAIL");

		$finish 

	end

endmodule

