class mac_monitor;
	mac_tx tx;
	virtual mac_inter vif;
	task run();
		vif=mac_tb.pif;
		$display("monitor");
		forever begin
			@(vif.mon_cb);
			if(vif.mon_cb.valid_out==1)begin
				tx=new();
				tx.start=vif.mon_cb.start;
				tx.a=vif.mon_cb.a;
				tx.b=vif.mon_cb.b;
				tx.done=vif.mon_cb.done;
				tx.valid_out=vif.mon_cb.valid_out;
				tx.cout=vif.mon_cb.cout;
				mac_com::mon2cov.put(tx);
				mac_com::mon2sbd.put(tx);
				tx.print("mon");
			end
		end

	endtask
endclass
