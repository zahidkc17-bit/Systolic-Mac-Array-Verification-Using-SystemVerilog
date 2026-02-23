`include "reg_stage.v"
`include "pe_mult.v"
module pe_top #(parameter DATA_WIDTH,NO,MUL,ACC)(clk,rst,clr,compute_en,ain,bin,mult_out,valid_in,reg_done,bout,aout,valid_pe);	

	input clk,rst,compute_en,valid_in,clr;
	input signed [DATA_WIDTH-1:0] ain,bin;
	output signed [MUL-1:0] mult_out;	
	output signed [DATA_WIDTH-1:0]bout,aout;
	output reg_done,valid_pe;
	
	wire [MUL-1:0]multin ;
	wire valid_s2;
	
	reg_stage #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) stage2(.clk(clk),.rst(rst),.multin(multin),.multout(mult_out),.valid_in(valid_s2),.reg_done(reg_done),.valid_s3(valid_pe));
	pe_mult #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) stage1(.clk(clk),.rst(rst),.compute_en(compute_en),.ain(ain),.bin(bin),.multout(multin),.valid_in(valid_in),.valid_s2(valid_s2),.bout(bout),.aout(aout),.clr(clr));

endmodule


