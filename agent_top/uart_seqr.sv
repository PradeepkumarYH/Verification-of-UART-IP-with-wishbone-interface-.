class uart_seqr extends uvm_sequencer #(uart_xtn);

	`uvm_component_utils(uart_seqr)
	
	function new(string name = "uart_seqr", uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
endclass
