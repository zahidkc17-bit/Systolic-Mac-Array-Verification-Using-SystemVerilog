class pe_env;
	pe_agent agent;
	pe_sbd sbd;

	task run();
		agent=new();
		sbd = new();
		fork
			agent.run();
			sbd.run();
		join
	endtask
endclass
