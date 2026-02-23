module reg_stage #(parameter DATA_WIDTH,ACC,MUL,NO) (clk,rst,multin,multout,valid_in,reg_done,valid_s3);
	input clk,rst,valid_in;
	input [MUL-1:0]multin;
	output [MUL-1:0]multout;
	output valid_s3;
	output reg reg_done;

	reg [MUL-1:0] multout_reg;
	reg valid_reg;

	always@(posedge clk)begin
		if(!rst)begin
			multout_reg <= 0;
			reg_done<=0;
		end
		else begin
			if(valid_in)begin
				multout_reg <= multin;
				reg_done<=1;
			end
		end
		valid_reg <= valid_in;
	end
	assign multout = multout_reg;
	assign valid_s3 = valid_reg;
endmodule
