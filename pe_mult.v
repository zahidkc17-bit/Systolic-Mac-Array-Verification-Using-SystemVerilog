module pe_mult  #(parameter DATA_WIDTH,ACC,MUL,NO) (clk,clr,rst,compute_en,ain,bin,multout,valid_in,valid_s2,bout,aout);
	input clk,rst,compute_en,valid_in,clr;
	input signed [DATA_WIDTH-1:0]ain,bin;
	reg signed [MUL-1:0] multout_reg;
	output logic signed [MUL-1:0] multout;
	output logic signed [DATA_WIDTH-1:0]bout,aout;
	output logic valid_s2;
	reg valid_reg;
	reg signed [DATA_WIDTH-1:0]bin_reg,ain_reg;


	always@(posedge clk)begin
		if(rst==1'b0) multout_reg <= 0;
		else if(clr)multout_reg<=0;
		else if(compute_en==1'b1)begin
			if(valid_in)begin 
				ain_reg<=ain;
				bin_reg<=bin;
				multout_reg <= ain_reg*bin_reg;
			end
		end
		else if(compute_en==0) begin
			if(valid_in==1) bin_reg <= bin;
		end
		valid_reg <= valid_in;
	end
	assign multout = multout_reg;
	assign valid_s2 = valid_reg;
	assign bout =(!compute_en && valid_in)?bin_reg:bout;
	assign aout = ain_reg;
endmodule
