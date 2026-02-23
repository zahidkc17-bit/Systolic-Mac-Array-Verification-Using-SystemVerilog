`include "pe_top.v"
`include "pe_add.sv"
module mac_4x4 #(parameter DATA_WIDTH,NO,MUL,ACC)(clk,rst,clr,valid_in,ain,bin,reg_done,compute_en,cout);
	input clk,rst,valid_in,compute_en,clr;
	input signed [DATA_WIDTH-1:0] ain[NO];
	input signed [DATA_WIDTH-1:0]bin[NO];
	output reg signed [ACC-1:0]cout[NO];
	output reg_done[3:0][3:0];
	genvar i,j,k;

	reg signed [DATA_WIDTH-1:0] a_bus[NO][NO+1];
	reg signed [DATA_WIDTH-1:0] b_bus[NO+1][NO];
	reg signed [ACC-1:0] cout_bus[NO+1][NO];
	wire valid_pe;

	generate
		for(i=0;i<NO;i=i+1)begin
			assign a_bus[i][0] = ain[i];
		end
		for(j=0;j<NO;j++)begin
			assign b_bus[0][j] = bin[j];
		end
		/*for(k=0;k<NO;k++)begin
			assign cout[k]= cout_bus[NO][k];
		end*/
	endgenerate

	generate
		for(i=0;i<NO;i=i+1)begin
			for(j=0;j<NO;j=j+1)begin
				pe_top #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) dut(.clk(clk),.rst(rst),.compute_en(compute_en),.ain(a_bus[i][j]),.bin(b_bus[i][j]),.aout(a_bus[i][j+1]),.bout(b_bus[i+1][j]),.valid_in(valid_in),.reg_done(reg_done[i][j]),.mult_out(cout_bus[i][j]),.valid_pe(valid_pe),.clr(clr));
			end
		end
		for(j=0;j<NO;j++)begin
			logic signed[MUL-1:0] col_multout[NO];
			for(i=0;i<NO;i++)begin
				assign col_multout[i]=cout_bus[i][j];
			end
			pe_add #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) acc(.clk(clk),.rst(rst),.pe_multin(col_multout),.valid_in(valid_pe),.clr(clr),.col_acc(cout[j]));
		end

	endgenerate
endmodule 

