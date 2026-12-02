// Two three-stage register chains: one is a clock domain crossing synchronizer
// (ASYNC_REG), the other a plain shift register. Different inputs, so the two
// chains cannot be merged. Only the plain chain may become a shift register LUT.
module xilinx_srl_async_reg_test(input clk, input a, input b, output qa, output qb);
	(* ASYNC_REG = "TRUE" *) reg [2:0] sync;
	reg [2:0] shreg;
	always @(posedge clk) begin
		sync <= {sync[1:0], a};
		shreg <= {shreg[1:0], b};
	end
	assign qa = sync[2];
	assign qb = shreg[2];
endmodule
