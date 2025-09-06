class uart_driver extends uvm_driver #(uart_xtn);

	`uvm_component_utils(uart_driver)

	virtual uart_if.drv_mp vif;
	agent_config a_cfg;
	
	function new(string name = "uart_driver", uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db#(agent_config)::get(this,"","agent_config",a_cfg))
			`uvm_fatal(get_type_name(),"Get Failed in driver");
	endfunction

	virtual function void connect_phase(uvm_phase phase);
		this.vif = a_cfg.vif;	
	endfunction
	
	virtual task run_phase(uvm_phase phase);

		@(vif.drv_cb)
		vif.drv_cb.wb_rst_i<=1'b0;
			@(vif.drv_cb)

		vif.drv_cb.wb_rst_i<=1'b1;

			vif.drv_cb.wb_stb_i<=1'b0;
			vif.drv_cb.wb_cyc_i<=1'b0;
			@(vif.drv_cb)

		vif.drv_cb.wb_rst_i<=1'b0;
		
		forever
		    begin
			seq_item_port.get_next_item(req);
			send_to_dut(req);
			seq_item_port.item_done();
		    end
	endtask
	
	virtual task send_to_dut(uart_xtn req);
		@(vif.drv_cb);
		vif.drv_cb.wb_sel_i<=4'b0001;

		vif.drv_cb.wb_stb_i<=1'b1;
		vif.drv_cb.wb_cyc_i<=1'b1;		

		vif.drv_cb.wb_adr_i<=req.wb_adr_i;
		vif.drv_cb.wb_we_i<=req.wb_we_i;
		vif.drv_cb.wb_dat_i<=req.wb_dat_i; 
		
		while(vif.drv_cb.wb_ack_o !== 1)
			@(vif.drv_cb);
		vif.drv_cb.wb_stb_i<=1'b0;
		vif.drv_cb.wb_cyc_i<=1'b0;
		
		// check for iir
		if(req.wb_adr_i == 3'd2 && req.wb_we_i == 1'b0)
		    begin
			while(vif.drv_cb.int_o!==1)
				@(vif.drv_cb);
					
			@(vif.drv_cb);
			@(vif.drv_cb);
			
			req.iir = vif.drv_cb.wb_dat_o;
			seq_item_port.put_response(req);
			$display("iir = %0d",req.iir);
		    end
		`uvm_info(get_type_name(),$sformatf("printing from  uart_driver %s",req.sprint()),UVM_LOW);

	endtask
endclass