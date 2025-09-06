class virtual_sequencer extends uvm_sequencer #(uart_xtn);
	
	`uvm_component_utils(virtual_sequencer)
	
	env_config m_cfg;
	
	uart_seqr seqrh[];
	
	function new (string name = "virtual_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		if(!uvm_config_db #(env_config)::get(this,"","env_config",m_cfg))
		    `uvm_fatal(get_type_name(),"get_failed");
		seqrh = new[m_cfg.no_of_agents];
		super.build_phase(phase);
	endfunction
	
endclass