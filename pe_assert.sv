module pe_assert(clk,rst,ain,bin,aout,bout,cout,compute_en,clr,valid_in,innitialize,valid_out,reg_done,complete);
	 input signed [common::DATA_WIDTH-1:0]ain,bin;
	 input signed [common:: DATA_WIDTH-1:0]aout,bout;
	 input signed [common:: ACC-1:0]cout;
	 input compute_en,clr,valid_in,innitialize;
	 input valid_out,reg_done,clk,rst;
	 input integer complete;



	 property preset;
	 	@(posedge clk)(rst) |-> (!$isunknown(valid_out) && !$isunknown(valid_in) && !$isunknown(aout) && !$isunknown(bout) && !$isunknown(bin) && !$isunknown(ain) && !$isunknown(cout)&& !$isunknown(innitialize)&& !$isunknown(reg_done)&& !$isunknown(compute_en)); 
	 endproperty
	 assert property(preset);

	 property reset;
	 	@(posedge clk)(!rst) |-> (valid_out==0 && valid_in==0 && aout==0 && bout==0 && bin==0 && ain==0 && cout==0 && innitialize==0 && reg_done==0 && compute_en==0); 
	  endproperty
	  assert property(reset);

	  property pipeline_fill;
	  	@(posedge clk) disable iff(!rst) complete==1 |-> ##5 (valid_out==1);
	endproperty
	assert property(pipeline_fill);
	
	property clr_acc;
	  	@(posedge clk) disable iff(!rst) clr==1 |=> (cout==0);
	endproperty
	assert property(clr_acc);

	property forwading;
		@(posedge clk) reg_done==1 |=>  (!$isunknown(aout)&& !$isunknown(bout));
	endproperty
	assert property(forwading);

	property output_valid;
		@(posedge clk) valid_out==1 |->  (!$isunknown(cout));
	endproperty
	assert property(output_valid);


	
endmodule

