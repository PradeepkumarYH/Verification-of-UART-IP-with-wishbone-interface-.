class uart_env extends uvm_env;

	`uvm_component_utils(uart_env)
	
	uart_agent agent[];
	env_config m_cfg;
	virtual_sequencer vsqrh;
	uart_scoreboard sb;

	
	function new(string name = "uart_env", uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		if(!uvm_config_db #(env_config)::get(this,"","env_config",m_cfg))
			`uvm_fatal(get_type_name(),"get FAILED")
		if(m_cfg.has_agent)
			agent = new[m_cfg.no_of_agents];
		foreach(agent[i])
			begin
				agent[i] = uart_agent::type_id::create($sformatf("uart_agent[%0d]",i),this);
				uvm_config_db #(agent_config)::set(this,$sformatf("uart_agent[%0d]*",i),"agent_config",m_cfg.ag_cfg[i]);
			end
		if(m_cfg.has_virtual_sequencer)
			vsqrh = virtual_sequencer::type_id::create("vsqrh",this);
		if(m_cfg.has_scoreboard)
			sb = uart_scoreboard::type_id::create("sb",this);			
		super.build_phase(phase);
	endfunction
	
	function void connect_phase(uvm_phase phase);
		if(m_cfg.has_virtual_sequencer)	
			begin
				for(int i=0;i<m_cfg.no_of_agents;i++)
					begin
						vsqrh.seqrh[i] = agent[i].seqrh;
					end
			end
		if(m_cfg.has_scoreboard)
			begin
			   agent[0].monh.mp.connect(sb.fifo_h[0].analysis_export);
			end
			begin
			   agent[1].monh.mp.connect(sb.fifo_h[1].analysis_export);
			end
		
	endfunction
	
endclass
