class uart_monitor extends uvm_monitor;

	`uvm_component_utils(uart_monitor)
	
	virtual uart_if.mon_mp vif;
	agent_config a_cfg;
	uart_xtn xtn;

	uvm_analysis_port #(uart_xtn) mp;
	
	function new(string name = "uart_monitor", uvm_component parent);
		super.new(name,parent);
		mp = new("mp",this);
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(agent_config)::get(this,"","agent_config",a_cfg))
			`uvm_fatal(get_type_name(),"Get Failed in driver");
	endfunction
	
	virtual function void connect_phase(uvm_phase phase);
		this.vif = a_cfg.vif;	
	endfunction

	task run_phase(uvm_phase phase);
		xtn = uart_xtn::type_id::create("xtn");
		forever
		  begin
		    collect_data();
		   
		  end
	endtask
	
	task collect_data();
      bit[7:0] a;

		//@(vif.mon_cb);
		@(vif.mon_cb);
		
		while(vif.mon_cb.wb_ack_o!==1)
			@(vif.mon_cb);
		
		xtn.wb_rst_i  = vif.wr_mon_cb.wb_rst_i;
		xtn.wb_adr_i =  vif.mon_cb.wb_adr_i;
		xtn.wb_sel_i =  vif.mon_cb.wb_sel_i;
		xtn.wb_we_i =  vif.mon_cb.wb_we_i;
		xtn.wb_stb_i =  vif.mon_cb.wb_stb_i;
		xtn.wb_cyc_i =  vif.mon_cb.wb_cyc_i;
		xtn.wb_dat_i =  vif.mon_cb.wb_dat_i;
		//xtn.wb_dat_o =  vif.mon_cb.wb_dat_o;
		
		//1 GET LCR 
		if(xtn.wb_adr_i == 3 && xtn.wb_we_i == 1)
			xtn.lcr = vif.mon_cb.wb_dat_i;
		
		//2 GET DLM 
		if(xtn.lcr[7] == 1 && xtn.wb_adr_i == 1 && xtn.wb_we_i == 1)
			xtn.dlm = vif.mon_cb.wb_dat_i;
		
		//3 GET DLL 
		if(xtn.lcr[7] == 1 && xtn.wb_adr_i == 0 && xtn.wb_we_i == 1)
			xtn.dll = vif.mon_cb.wb_dat_i;
		
		//4 GET LCR 
		if(xtn.wb_adr_i == 3 && xtn.wb_we_i == 1)
			xtn.lcr = vif.mon_cb.wb_dat_i;
	
		//5 GET FCR 
		if(xtn.lcr[7] == 0 && xtn.wb_adr_i == 2 && xtn.wb_we_i == 1)
			xtn.fcr = vif.mon_cb.wb_dat_i;
	
		//6 GET MCR 
		if(xtn.lcr[7] == 0 && xtn.wb_adr_i == 4 && xtn.wb_we_i == 1)
			xtn.mcr = vif.mon_cb.wb_dat_i;

		//7 GET IER 
		if(xtn.lcr[7] == 0 && xtn.wb_adr_i == 1 && xtn.wb_we_i == 1)
			xtn.ier = vif.mon_cb.wb_dat_i;
		
		//8 GET THR 
		if(xtn.lcr[7] == 0 && xtn.wb_adr_i == 0 && xtn.wb_we_i == 1)
		   begin
			xtn.thr.push_back(vif.mon_cb.wb_dat_i);
	 	   end

	 	//9 GET IIR 
		if(xtn.lcr[7] == 0 && xtn.wb_adr_i == 2 && xtn.wb_we_i == 0)
		    begin
				/* while(vif.mon_cb.int_o!==1)
					begin
						@(vif.mon_cb);
						//$display("WHO ARE YOU?",vif.mon_cb.int_o);
					end
				@(vif.mon_cb);
				//@(vif.mon_cb);
			 */
				xtn.iir = vif.mon_cb.wb_dat_o;
		    end
		
		//10 GET LSR
		if(xtn.lcr[7] == 0 && xtn.wb_adr_i == 5 && xtn.wb_we_i == 0)
			xtn.lsr = vif.mon_cb.wb_dat_o;

		
		//11 GET RCB
		if(xtn.lcr[7] == 0 && xtn.wb_adr_i == 0 && xtn.wb_we_i == 0)
			xtn.rcb.push_back(vif.mon_cb.wb_dat_o);


		`uvm_info("UART_MONITOR",$sformatf("printing from uart_monitor %s",xtn.sprint()),UVM_LOW);
	
		mp.write(xtn);

		
	endtask
		
endclass
