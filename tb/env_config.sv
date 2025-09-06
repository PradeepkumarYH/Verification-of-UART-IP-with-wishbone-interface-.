class env_config extends uvm_object;

	`uvm_object_utils(env_config)
	
	agent_config ag_cfg[];
	
	int no_of_agents = 2;
	
	
	bit has_agent = 1;
	bit has_sb = 1;
	bit has_virtual_sequencer=1;
	bit has_scoreboard=1;
	
	function new(string name = "env_config");
		super.new(name);
	endfunction

endclass
