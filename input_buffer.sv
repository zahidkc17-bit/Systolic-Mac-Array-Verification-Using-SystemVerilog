module input_buffer #(parameter DATA_WIDTH,NO,MUL,ACC) (clk,rst,a,b,compute_en,aout,bout,valid_in);
	input clk,rst,compute_en,valid_in;
	input signed [DATA_WIDTH-1:0] a[NO][NO];
	input signed [DATA_WIDTH-1:0] b[NO][NO];
	output logic signed [DATA_WIDTH-1:0] aout[NO];
	output logic signed [DATA_WIDTH-1:0] bout[NO];
	integer p,q;

	always_ff @(posedge clk)begin
		if(rst==0)begin
			for(integer i=0;i<NO;i++)begin
				aout[i] <= 0;
				bout[i] <= 0;
			end
			p<=0;
			//count_inn<=0;
		end
		else if(valid_in==0)begin
			for(integer i=0;i<NO;i++)begin
				//aout[i] <= 0;
				bout[i] <= 0;
			end
			p<=0;
			//count_inn<=0;
		end
		else if(!compute_en)begin
			if(p<NO)begin
				for(q=0;q<NO;q++)begin
					//aout[q] <= a[q][p];
					bout[q] <= b[(NO-1)-p][q];
				end
				if(p<NO-1) p<=p+1;
				else begin
					p<=0;
					//count_inn<=0;;
				end
			end
		end
		else if(compute_en)begin
			if(p<NO)begin
				for(q=0;q<NO;q++)begin
					aout[q] <= a[p][q];
				end
				if(p<NO-1) p<=p+1;
				else begin
					p<=0;
					//count_inn<=0;;
				end
			end
		end
	end
endmodule

