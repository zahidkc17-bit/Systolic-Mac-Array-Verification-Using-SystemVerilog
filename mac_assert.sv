module mac_assert(clk,rst,a,b,cout,valid_out,start,done);
	input signed [mac_com::DATA_WIDTH-1:0] a[mac_com::NO][mac_com::NO];
	input signed [mac_com::DATA_WIDTH-1:0] b[mac_com::NO][mac_com::NO];
	input start,done;
	input signed [mac_com::ACC-1:0] cout[mac_com::NO][mac_com::NO];
	input valid_out,clk,rst;

	property preset;
		@(posedge clk)(rst) |-> (!$isunknown(valid_out)  && !$isunknown(cout) && !$isunknown(a) && !$isunknown(b)) ;
	endproperty
	assert property(preset);
	
	property reset;
		@(posedge clk)(!rst) |=> ((valid_out==0)) ;
	endproperty
	assert property(reset);

	property valid_result;
		@(posedge clk)(valid_out) |-> (!$isunknown(cout)) ;
	endproperty
	assert property(valid_result);

endmodule
