class pe_agent;
	pe_gen gen;
	pe_bfm bfm;
	pe_mon mon;
	pe_cov cov;

	task run();
		gen = new();
		bfm = new();
		mon = new();
		cov = new();
		fork
			gen.run();
			bfm.run();
			mon.run();
			cov.run();
		join
	endtask
endclass
