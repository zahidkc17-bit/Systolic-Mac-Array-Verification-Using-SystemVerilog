class pe_bfm;
	pe_trans tx;
	virtual pe_interface vif;

	task run();
		vif=pe_tb.pif;
		common::count=0;
		forever begin
			//$display("%t bfm time",$time);
			common::gen2bfm.get(tx);
			common::count=common::count+1;
			drive(tx);
			//drive_out(tx);
			//tx.print("bfm");	
		end
	endtask
	task drive(pe_trans tx);
		@(vif.bfm_cb);
		vif.bfm_cb.ain<=tx.ain;
		vif.bfm_cb.bin<=tx.bin;
		vif.bfm_cb.compute_en<=tx.compute_en;
		vif.bfm_cb.clr<=tx.clr;
		vif.bfm_cb.valid_in<=tx.valid_in;
		vif.bfm_cb.innitialize<=tx.innitialize;
		if(vif.bfm_cb.reg_done==1'b1)begin
			//@(vif.bfm_cb);
			tx.aout=vif.bfm_cb.aout;
			tx.bout=vif.bfm_cb.bout;
		end

		if(vif.bfm_cb.valid_out==1'b1)begin
			//wait(vif.bfm_cb.valid_out==1'b1);
			tx.valid_out = vif.bfm_cb.valid_out;
			//$display("happened");
			tx.cout = vif.bfm_cb.cout;
			//@(vif.bfm_cb);
			//vif.bfm_cb.clr<=1'b1;
			//vif.bfm_cb.valid_in<=1'b0;
		end
		
	endtask
endclass
