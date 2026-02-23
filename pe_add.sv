module pe_add  #(parameter DATA_WIDTH,ACC,MUL,NO) (clk,rst,pe_multin,valid_in,clr,col_acc);
	input clk,rst,valid_in,clr;
	input signed [MUL-1:0] pe_multin[NO];
	output logic signed [ACC-1:0] col_acc;
	logic signed [ACC-1:0] cout_reg;
	//output valid_out;

	always_comb begin
		cout_reg =  0;
		for(int i=0;i<NO;i++)begin
			cout_reg = cout_reg + pe_multin[i];
		end
	end
	always_ff @(posedge clk)begin
		if(rst==1'b0)begin
			//cout_reg <=0;
			col_acc<=0;
		end
		else if(clr==1'b1)begin
			//cout_reg <= 0;
			col_acc <= 0;
		end
		else begin
			if(valid_in)begin
				col_acc<= cout_reg;
			end
		end
	end
// 	assign cout_reg1 = (shift && !shift_sel)? scan_in:0;
	//assign scan_out =(shift_sel==0)? cout_reg1: cout_reg2;
endmodule
