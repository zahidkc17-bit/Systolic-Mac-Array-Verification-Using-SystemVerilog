class mac_agent;
	mac_gen gen;
	mac_bfm bfm;
	mac_monitor mon;
	mac_cov cov;
	task run();
		$display("agent");
		gen=new();
		bfm=new();
		mon=new();
		cov=new();
		fork
			gen.run();
			bfm.run();
			mon.run();
			cov.run();
		join
	endtask
endclass
