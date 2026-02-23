module pe_add  #(parameter DATA_WIDTH,ACC,MUL,NO) (clk,rst,multin,scan_in,scan_out,valid_in,innitialize,shift,hold,clr,shift_sel);
	input clk,rst,valid_in,innitialize,shift,clr,hold,shift_sel;
	input signed [MUL-1:0] multin;
	output signed[ACC-1:0]scan_out;
	input signed[ACC-1:0]scan_in;
	reg signed [ACC-1:0] acc;
	reg [2:0]count;
	reg signed [ACC-1:0] cout_reg1,cout_reg2;
	//output valid_out;
	reg valid_reg,wr_ptr;	
	always@(posedge clk)begin
		if(rst==1'b0)begin
			acc<=0;
			count <= 0;
			cout_reg1 <= 0;
			cout_reg2 <=0;	
			wr_ptr <=0;
		end
		else if(clr==1'b1)begin
			acc<=0;
			count <= 0;
			cout_reg1 <= 0;
			cout_reg2 <= 0;
		end
		else begin
			if(valid_in)begin
				if(hold)acc<=acc;
				else begin
					if(count==NO-1)begin
						if(wr_ptr==0)begin
							cout_reg1 <= acc + multin;
							valid_reg<=1;
						end
						else begin
							cout_reg2 <= acc + multin;
							valid_reg<=1;
						end
						wr_ptr<=~wr_ptr;
					end	
					else if(shift)begin
						if(shift_sel==0) cout_reg1 <= scan_in;
						else cout_reg2 <= scan_in;
					end
					if(count==NO+1)begin
						acc<=multin;
						count <=1;
						valid_reg<=0;
					end
					else if(multin!=0) begin
						acc <= acc+multin; 
						count <= count+1;
					end	
				end
			end
		end
	end
// 	assign cout_reg1 = (shift && !shift_sel)? scan_in:0;
	assign scan_out =(shift_sel==0)? cout_reg1: cout_reg2;
endmodule
