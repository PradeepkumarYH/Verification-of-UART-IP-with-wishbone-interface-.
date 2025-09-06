class virtual_seq extends uvm_sequence #(uvm_sequence_item);
	
	`uvm_object_utils(virtual_seq)
	
	uart_seqr seqrh[];
	
	env_config m_cfg;
	virtual_sequencer vsqrh;
	
	function new(string name = "virtual_seq");
		super.new(name);
	endfunction
	
	virtual task body();
		if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",m_cfg))
			`uvm_fatal(get_full_name(),"Get Failed")
		
		seqrh = new[m_cfg.no_of_agents];
		
		assert($cast(vsqrh,m_sequencer))
			else	
				begin
					`uvm_error("BODY","Error in $cast of virual seqs")
				end
		foreach(seqrh[i])
			seqrh[i] = vsqrh.seqrh[i];
	endtask

endclass

//---------------------------------------------FULL DUPLEX--------------------------------

class full_duplex_vsqrh extends virtual_seq;
	
	`uvm_object_utils(full_duplex_vsqrh)
	
	full_duplex1 fd1;
	full_duplex2 fd2;
	
	
	function new(string name = "full_duplex_vsqrh");
		super.new(name);
	endfunction
	
	virtual task body();
		super.body();
		fd1 = full_duplex1::type_id::create("fd1");
		fd2 = full_duplex2::type_id::create("fd2");
		
		fork 
			begin
				fd1.start(seqrh[0]);
			end
			begin
				fd2.start(seqrh[1]);
			end
		join
	endtask
	
endclass

//-------------------------------------------- HALF DUPLEX ----------------------------------
class half_duplex_vsqrh extends virtual_seq;
	
	`uvm_object_utils(half_duplex_vsqrh)
	
	half_duplex1 ha1;
	half_duplex2 ha2;
	
	function new(string name = "half_duplex_vsqrh");
		super.new(name);
	endfunction
		
	virtual task body();
		super.body();
		ha1 = half_duplex1::type_id::create("ha1");
		ha2 = half_duplex2::type_id::create("ha2");
		
		fork	
			begin
				ha1.start(seqrh[0]);
			end
			begin
				ha2.start(seqrh[1]);
			end
		join
	endtask
endclass

//-------------------------------------------- LOOP BACK ----------------------------------

class loopback_vsqrh extends virtual_seq;
	
	`uvm_object_utils(loopback_vsqrh)
	
	loopback1 lb1;
	loopback2 lb2;
	
	function new(string name = "loopback_vsqrh");
		super.new(name);
	endfunction
		
	virtual task body();
	
		super.body();
		
		lb1 = loopback1::type_id::create("lb1");
		lb2 = loopback2::type_id::create("lb2");
		
		fork	
			begin
				lb1.start(seqrh[0]);
			end
			begin
				lb2.start(seqrh[1]);
			end
		join
	endtask
endclass

//--------------------------------------------- PARITY CHECK ERROR ---------------------------------------

class parity_vsqrh extends virtual_seq;
	
	`uvm_object_utils(parity_vsqrh)
	
	paritycheck1 lb1;
	paritycheck2 lb2;
	
	function new(string name = "parity_vsqrh");
		super.new(name);
	endfunction
		
	virtual task body();
	
		super.body();
		
		lb1 = paritycheck1::type_id::create("lb1");
		lb2 = paritycheck2::type_id::create("lb2");
		
		fork	
			begin
				lb1.start(seqrh[0]);
			end
			begin
				lb2.start(seqrh[1]);
			end
		join
	endtask
endclass

//--------------------------------------------- FRAMING ERROR ---------------------------------------

class framing_vsqrh extends virtual_seq;
	
	`uvm_object_utils(framing_vsqrh)
	
	framing1 lb1;
	framing2 lb2;
	
	function new(string name = "framing_vsqrh");
		super.new(name);
	endfunction
		
	virtual task body();
	
		super.body();
		
		lb1 = framing1::type_id::create("lb1");
		lb2 = framing2::type_id::create("lb2");
		
		fork	
			begin
				lb1.start(seqrh[0]);
			end
			begin
				lb2.start(seqrh[1]);
			end
		join
	endtask
endclass

//--------------------------------------------- OVERRUN ERROR ---------------------------------------

class overrun_vsqrh extends virtual_seq;
	
	`uvm_object_utils(overrun_vsqrh)
	
	overrun1 lb1;
	overrun2 lb2;
	
	function new(string name = "overrun_vsqrh");
		super.new(name);
	endfunction
		
	virtual task body();
	
		super.body();
		
		lb1 = overrun1::type_id::create("lb1");
		lb2 = overrun2::type_id::create("lb2");
		
		fork	
			begin
				lb1.start(seqrh[0]);
			end
			begin
				lb2.start(seqrh[1]);
			end
		join
	endtask
endclass

//--------------------------------------------- BREAK INTERRUPT ---------------------------------------

class breakin_vsqrh extends virtual_seq;
	
	`uvm_object_utils(breakin_vsqrh)
	
	break_interrupt1 lb1;
	break_interrupt2 lb2;
	
	function new(string name = "breakin_vsqrh");
		super.new(name);
	endfunction
		
	virtual task body();
	
		super.body();
		
		lb1 = break_interrupt1::type_id::create("lb1");
		lb2 = break_interrupt2::type_id::create("lb2");
		
		fork	
			begin
				lb1.start(seqrh[0]);
			end
			begin
				lb2.start(seqrh[1]);
			end
		join
	endtask
endclass

//--------------------------------------------- TIME OUT ---------------------------------------

class time_out_vsqrh extends virtual_seq;
	
	`uvm_object_utils(time_out_vsqrh)
	
	timeout1 lb1;
	timeout2 lb2;
	
	function new(string name = "time_out_vsqrh");
		super.new(name);
	endfunction
		
	virtual task body();
	
		super.body();
		
		lb1 = timeout1::type_id::create("lb1");
		lb2 = timeout2::type_id::create("lb2");
		
		fork	
			begin
				lb1.start(seqrh[0]);
			end
			begin
				lb2.start(seqrh[1]);
			end
		join
	endtask
endclass


//--------------------------------------------- THR EMPTY ---------------------------------------

class thr_empty_vsqrh extends virtual_seq;
	
	`uvm_object_utils(thr_empty_vsqrh)
	
	thr_empty1 lb1;
	thr_empty2 lb2;
	
	function new(string name = "thr_empty_vsqrh");
		super.new(name);
	endfunction
		
	virtual task body();
	
		super.body();
		
		lb1 = thr_empty1::type_id::create("lb1");
		lb2 = thr_empty2::type_id::create("lb2");
		
		fork	
			begin
				lb1.start(seqrh[0]);
			end
			begin
				lb2.start(seqrh[1]);
			end
		join
	endtask
endclass

