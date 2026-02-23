class mac_env;
	mac_agent agent;
	mac_sbd sbd;

	task run();
		$display("env is happening");
		agent=new();
		sbd = new();
		fork
			agent.run();
			sbd.run();
		join
	endtask
endclass
