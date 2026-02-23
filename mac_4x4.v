`include "pe_top.v"
module mac_4x4 #(parameter DATA_WIDTH,NO,MUL,ACC)(clk,clr,rst,valid_in,valid_out,ain,bin,cout,reg_done,innitialize,compute_en);
	input clk,rst,valid_in,compute_en,innitialize,clr;
	input signed [DATA_WIDTH-1:0] ain[3:0];
	input signed [DATA_WIDTH-1:0]bin[3:0];
	output signed [ACC-1:0]cout[3:0][3:0];
	output valid_out[3:0][3:0], reg_done[3:0][3:0];
	genvar i,j;

	reg signed [DATA_WIDTH-1:0] a_bus[3:0][4:0];
	reg signed [DATA_WIDTH-1:0] b_bus[4:0][3:0];

	generate
		for(i=0;i<NO;i=i+1)begin
			assign a_bus[i][0] = ain[i];
			assign b_bus[0][i] = bin[i];
		end
	endgenerate

	generate
		for(i=0;i<NO;i=i+1)begin
			for(j=0;j<NO;j=j+1)begin
				pe_top #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) dut(.clk(clk),.rst(rst),.compute_en(compute_en),.clr(clr),.ain(a_bus[i][j]),.bin(b_bus[i][j]),.aout(a_bus[i][j+1]),.bout(b_bus[i+1][j]),.cout(cout[i][j]),.valid_in(valid_in),.valid_out(valid_out[i][j]),.reg_done(reg_done[i][j]),.innitialize(innitialize),.clr(clr));
			end
		end
	endgenerate
endmodule 
module tb;
	parameter DATA_WIDTH=8;
	parameter NO=4;
	parameter MUL=2*DATA_WIDTH;
	parameter ACC= MUL + $clog2(NO);

	reg clk,rst,valid_in,compute_en,innitialize,clr;
	reg signed [DATA_WIDTH-1:0] ain[3:0];
	reg signed [DATA_WIDTH-1:0]bin[3:0];
	wire signed [ACC-1:0]cout[3:0][3:0];
	wire valid_out[3:0][3:0], reg_done[3:0][3:0];
	integer i;

	
	mac_4x4 #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) dut1(.clk(clk),.clr(clr),.rst(rst),.valid_in(valid_in),.valid_out(valid_out),.ain(ain),.bin(bin),.cout(cout),.reg_done(reg_done),.innitialize(innitialize),.compute_en(compute_en));

	always #5 clk=~clk;
	initial begin
		clk = 0;
		rst = 0;
		clr = 1;
		valid_in = 0;
		repeat(2)@(posedge clk);
		rst = 1;
		clr = 0;
		valid_in =1;
		compute_en = 1;
	end
	initial begin
		wait(rst==1'b1);
		//generate
		for(i=0;i<NO;i=i+1) begin
			ain[i] = $random();
			bin[i] = $random();
			@(posedge clk);
		end
		//endgenerate
	end
	initial begin
		//wait(valid_out);
		//$display("cout = %d",cout);
		#1000;
		$finish;
	end
endmodule
