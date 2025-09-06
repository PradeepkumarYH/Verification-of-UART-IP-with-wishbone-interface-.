class uart_agent extends uvm_agent;

	`uvm_component_utils(uart_agent)
	
	uart_driver drvh;
	uart_seqr seqrh;
	uart_monitor monh;
	agent_config ag_cfg;

	
	function new(string name = "uart_agent", uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		
		if(!uvm_config_db #(agent_config)::get(this,"","agent_config",ag_cfg))
			`uvm_fatal(get_type_name(),"get FAILED")
			
		monh = uart_monitor::type_id::create("monh",this);
		
		if(ag_cfg.is_active == UVM_ACTIVE)
			begin
				drvh = uart_driver::type_id::create("drvh",this);
				seqrh = uart_seqr::type_id::create("seqrh",this);		
			end
		super.build_phase(phase);
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		if(ag_cfg.is_active == UVM_ACTIVE)
			drvh.seq_item_port.connect(seqrh.seq_item_export);
	endfunction
	
endclass