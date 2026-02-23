class mac_bfm;
	mac_tx tx;
	virtual mac_inter vif;

	task run();
		vif=mac_tb.pif;
		forever begin
			mac_com::gen2bfm.get(tx);
			drive(tx);
		//	tx.print("bfm");
		end
	endtask
	task drive(mac_tx tx);
		@(vif.bfm_cb);
		vif.bfm_cb.a<=tx.a;
		vif.bfm_cb.b<=tx.b;
		vif.bfm_cb.start<=tx.start;
		vif.bfm_cb.done<=tx.done;
		wait(vif.bfm_cb.valid_out==1'b1);
		tx.valid_out=vif.bfm_cb.valid_out;
		tx.cout = vif.bfm_cb.cout;
		if(tx.done==1) vif.bfm_cb.start<=0;
	endtask
endclass
