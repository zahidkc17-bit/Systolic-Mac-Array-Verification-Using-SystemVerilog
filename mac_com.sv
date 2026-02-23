class mac_com;
	parameter DATA_WIDTH=8;
	parameter NO=4;
	parameter MUL=2*DATA_WIDTH;
	parameter ACC= MUL + $clog2(NO);
	static mailbox gen2bfm=new();
	static mailbox bfm2mon=new();
	static mailbox mon2cov=new();
	static mailbox mon2sbd=new();
	static longint max_pos =(1<<(mac_com::DATA_WIDTH-1))-1;
	static longint max_neg = -(1<<(mac_com::DATA_WIDTH-1));
	static string test_name="all_test";
endclass
