class pe_mon;
	pe_trans tx;
	virtual pe_interface vif;

	task run();
		vif=pe_tb.pif;
		forever begin
			@(vif.mon_cb);
			if(vif.mon_cb.valid_in)begin
				tx = new();
				tx.ain = vif.mon_cb.ain;
				tx.bin = vif.mon_cb.bin;
				tx.valid_in = 1;
				tx.innitialize = vif.mon_cb.innitialize;
				tx.clr = vif.mon_cb.clr;
				tx.compute_en = vif.mon_cb.compute_en;

				common::mon2cov.put(tx);
				common::mon2sbd.put(tx);
				tx.print("input");
			end
			if(vif.mon_cb.valid_out)begin
				tx=new();
				tx.cout = vif.mon_cb.cout;
				tx.valid_out = 1;
				common::mon2cov.put(tx);
				common::mon2sbd.put(tx);
				tx.print("output");

			end
		end
	endtask
endclass

