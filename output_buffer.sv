module output_buffer #(parameter DATA_WIDTH,NO,MUL,ACC) (clk,clr,rst,stream,cin,cout,valid_out,stream);
	input clk,rst,stream,clr;
	input signed [ACC-1:0]cin [NO];
	output logic signed [ACC-1:0] cout[NO][NO];
	output logic valid_out;

	logic [3:0] t;
	logic capture;
	always_ff@(posedge clk)begin
		if(!rst)begin
			t<=0;
			capture<=0;
			valid_out<=0;
			for(integer i=0;i<NO;i++)begin
				for(integer j=0;j<NO;j++)begin
					cout[i][j]<=0;
				end
			end
		end
		else if(clr)begin
			t<=0;
			capture<=0;
			valid_out<=0;
			for(integer i=0;i<NO;i++)begin
				for(integer j=0;j<NO;j++)begin
					cout[i][j]<=0;
				end
			end
		end
		else begin
			if(stream)begin
				capture<=1;
				t<=0;
				valid_out<=0;
			end
			if(capture)begin
				for(int c=0;c<NO;c++)begin
					int row;
					row = t-c;
					if(row>=0&&row<NO)begin
						cout[row][c]<=cin[c];
					end
				end
				if(t==(2*NO-1))begin
					capture <=0;
					valid_out <=1;
				end else begin
					t<=t+1;
				end
			end
		end		
	end
endmodule
