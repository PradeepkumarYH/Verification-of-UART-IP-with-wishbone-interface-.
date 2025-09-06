class utest extends uvm_test;

	`uvm_component_utils(utest)
	
	env_config m_cfg;
	agent_config a_cfg[];

	uart_env envh;
	
	bit has_agent = 1;
	int no_of_agents = 2;
	
	function new(string name = "utest", uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		m_cfg = env_config::type_id::create("m_cfg");
		m_cfg.ag_cfg = new[no_of_agents];
		if(m_cfg.has_agent)
			begin
				a_cfg = new[no_of_agents];
				foreach(a_cfg[i])
					begin
						a_cfg[i] = agent_config::type_id::create($sformatf("a_cfg[%0d]",i));
						
						if(!uvm_config_db#(virtual uart_if)::get(this,"",$sformatf("vif%0d",i),a_cfg[i].vif))
							`uvm_fatal(get_type_name(),"getting vif failed")
						
						a_cfg[i].is_active = UVM_ACTIVE;
						m_cfg.ag_cfg[i] = a_cfg[i];
					end
			end

		m_cfg.has_agent=has_agent;
		
		uvm_config_db#(env_config)::set(this,"*","env_config",m_cfg);
		envh = uart_env::type_id::create("envh",this);
		super.build_phase(phase);
	endfunction

	function void end_of_elaboration_phase(uvm_phase phase);
		uvm_top.print_topology;
	endfunction
	
endclass

//============================================= TEST CASE 1 FULL DUPLEX ==================================================
class full_duplex extends utest;

	`uvm_component_utils(full_duplex)
	
	full_duplex_vsqrh fdv;

	function new(string name = "full_duplex", uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
			fdv = full_duplex_vsqrh::type_id::create("fdv");
			fdv.start(envh.vsqrh);
		#400;
		phase.drop_objection(this);
	endtask

endclass

//=============================================== TEST CASE 2 HALF DUPLEX ==================================================

class half_duplex extends utest;

	`uvm_component_utils(half_duplex)
	
	half_duplex_vsqrh hd;
	
	function new(string name = "half_duplex", uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
			hd = half_duplex_vsqrh::type_id::create("hd");
			hd.start(envh.vsqrh);
		#400;
		phase.drop_objection(this);
	endtask
	
	
endclass

//=============================================== TEST CASE 3 LOOPBACK DUPLEX ==================================================

class loopback extends utest;

	`uvm_component_utils(loopback)
	
	loopback_vsqrh lb;
	
	function new(string name = "loopback", uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
			lb = loopback_vsqrh::type_id::create("lb");
			lb.start(envh.vsqrh);
		#400;
		phase.drop_objection(this);
	endtask
	
endclass

//=============================================TEST CASE 4 PARITY CHECK ==================================================

class paritycheck extends utest;

	`uvm_component_utils(paritycheck)
	
	parity_vsqrh lb;
	
	function new(string name = "paritycheck", uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
			lb = parity_vsqrh::type_id::create("lb");
			lb.start(envh.vsqrh);
		#500;
		phase.drop_objection(this);
	endtask
	
endclass

//========================================= TEST CASE 5 FRAMING ERROR ==================================================

class framing extends utest;

	`uvm_component_utils(framing)
	
	framing_vsqrh lb;
	
	function new(string name = "framing", uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
			lb = framing_vsqrh::type_id::create("lb");
			lb.start(envh.vsqrh);
		#500;
		phase.drop_objection(this);
	endtask
	
endclass

//========================================= TEST CASE 6 OVERRUN ERROR ==================================================

class overrun extends utest;

	`uvm_component_utils(overrun)
	
	overrun_vsqrh lb;
	
	function new(string name = "overrun", uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
			lb = overrun_vsqrh::type_id::create("lb");
			lb.start(envh.vsqrh);
		#500;
		phase.drop_objection(this);
	endtask
	
endclass

//========================================= TEST CASE 7 BREAK INTERRUPT ERROR ==================================================

class breakinterrupt extends utest;

	`uvm_component_utils(breakinterrupt)
	
	breakin_vsqrh lb;
	
	function new(string name = "breakinterrupt", uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
			lb = breakin_vsqrh::type_id::create("lb");
			lb.start(envh.vsqrh);
		#500;
		phase.drop_objection(this);
	endtask
	
endclass

//======================================= TEST CASE 8 TIMEOUT ERROR ==================================================

class timeout extends utest;

	`uvm_component_utils(timeout)
	
	time_out_vsqrh lb;
	
	function new(string name = "timeout", uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
			lb = time_out_vsqrh::type_id::create("lb");
			lb.start(envh.vsqrh);
		#500;
		phase.drop_objection(this);
	endtask
	
endclass

//======================================= TEST CASE 9 THR EMPTY ==================================================

class thr_empty extends utest;

	`uvm_component_utils(thr_empty)
	
	thr_empty_vsqrh lb;
	
	function new(string name = "thr_empty", uvm_component parent);
		super.new(name,parent);
	endfunction

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
			lb = thr_empty_vsqrh::type_id::create("lb");
			lb.start(envh.vsqrh);
		#500;
		phase.drop_objection(this);
	endtask
	
endclass
