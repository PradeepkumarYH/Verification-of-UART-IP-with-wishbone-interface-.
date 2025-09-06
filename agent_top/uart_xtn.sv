class uart_xtn extends uvm_sequence_item;
	
	rand bit[2:0] wb_adr_i;
	rand bit[7:0] wb_dat_i;
	rand bit wb_we_i;
	rand bit[3:0] wb_sel_i;
	
	bit wb_ack_o;
	bit wb_stb_i;
	bit wb_cyc_i;
	
	bit[7:0] wb_dat_o;

	bit[7:0] dlm;
	bit[7:0] dll;
	bit[7:0] lcr;
	bit[7:0] ier;
	bit[7:0] fcr;
	bit[7:0] mcr;
	bit[7:0] iir;
	bit[7:0] lsr;
	bit[7:0] msr;



	bit[7:0] thr[$];	// trasmitter bus fifo
	bit[7:0] rcb[$];	// reciever bus fifo
	
	`uvm_object_utils(uart_xtn)
	
	function new(string name ="uart_xtn");
		super.new(name);
	endfunction
	
	function void do_print(uvm_printer printer);
		printer.print_field("wb_adr_i",this.wb_adr_i,3,UVM_DEC);
		printer.print_field("wb_we_i",this.wb_we_i,1,UVM_DEC);
		printer.print_field("wb_dat_i",this.wb_dat_i,8,UVM_DEC);
		//printer.print_field("wb_sel_i",this.wb_sel_i,4,UVM_DEC);

		printer.print_field("dlm",this.dlm,8,UVM_BIN);
		printer.print_field("dll",this.dll,8,UVM_BIN);
		printer.print_field("lcr",this.lcr,8,UVM_BIN);
		printer.print_field("fcr",this.fcr,8,UVM_BIN);
		printer.print_field("mcr",this.mcr,8,UVM_BIN);
		printer.print_field("ier",this.ier,8,UVM_BIN);
		printer.print_field("iir",this.iir,8,UVM_BIN);
		printer.print_field("lsr",this.lsr,8,UVM_BIN);
		printer.print_field("msr",this.msr,8,UVM_BIN);


		foreach(thr[i])
			printer.print_field($sformatf("thr[%0d]",i),this.thr[i],8,UVM_DEC);
		foreach(rcb[i])
			printer.print_field($sformatf("rcb[%0d]",i),this.rcb[i],8,UVM_DEC);
	   
		printer.print_field("wb_dat_o",this.wb_dat_o,8,UVM_DEC);
	endfunction

endclass		
