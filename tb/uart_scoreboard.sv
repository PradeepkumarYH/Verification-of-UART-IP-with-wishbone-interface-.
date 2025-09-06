class uart_scoreboard extends uvm_scoreboard;

	`uvm_component_utils(uart_scoreboard)
		
	uvm_tlm_analysis_fifo #(uart_xtn) fifo_h[];
	env_config m_cfg;

	uart_xtn xtn1;
	uart_xtn xtn2;
	int thr1size,thr2size;
	int rcb1size,rcb2size;

	function new(string name = "uart_scoreboard",uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",m_cfg))
			`uvm_fatal(get_type_name(),"get failed")
		
		fifo_h = new[m_cfg.no_of_agents];
		
		foreach(fifo_h[i])
			fifo_h[i] = new($sformatf("fifo_h[%0d]",i),this);

		xtn1 = uart_xtn::type_id::create("xtn1");
		xtn2 = uart_xtn::type_id::create("xtn2");
		

	
	endfunction

	virtual task run_phase(uvm_phase phase);
		
		fork
		  forever
		    begin
			fifo_h[0].get(xtn1);
			`uvm_info(get_type_name,$sformatf("From Uart1 %s",xtn1.sprint()),UVM_LOW)
		    end 
		  forever
		   begin
			fifo_h[1].get(xtn2);
			`uvm_info(get_type_name,$sformatf("From Uart2 %s",xtn2.sprint()),UVM_LOW)

		   end
		join
	
	endtask
	
	virtual function void check_phase(uvm_phase phase);
	
		thr1size = xtn1.thr.size();
		thr2size = xtn2.thr.size();

		rcb1size = xtn1.rcb.size();
		rcb2size = xtn2.rcb.size();	
		
		// FULL_DUPLEX	
		if(thr1size!=0 && thr2size!=0 && xtn1.thr == xtn2.rcb && xtn2.thr == xtn1.rcb)
			`uvm_info(get_type_name(),"\n\n====================================================== FULL DUPLEX SUCCESSFUL===================================================\n",UVM_LOW)
					
		// HALF DUPLEX	xtn1.mcr == 8'b00010000 && 
		else if(thr1size !=0 && thr2size == 0 && xtn1.thr == xtn2.rcb)
			`uvm_info(get_type_name(),"\n\n====================================================== HALF DUPLEX SUCCESSFUL===================================================\n",UVM_LOW)	

		//LOOPBACK	
		else if(xtn1.mcr[4] == 1 && xtn1.thr == xtn1.rcb && xtn2.thr == xtn2.rcb)
			`uvm_info(get_type_name(),"\n\n====================================================== LOOPBACK MODE SUCCESSFUL=================================================\n",UVM_LOW)
		
		//PARITY ERROR
		else if(xtn1.lcr[3] == 1 && xtn1.ier[2] == 1 && xtn1.iir[3:1] == 3 && xtn1.lsr[2]==1)
			`uvm_info(get_type_name(),"\n\n====================================================== PARITY CHECK SUCCESSFUL DETECTED ========================================\n",UVM_LOW)
		
		//FRAMING ERROR
		else if(xtn1.ier[2] == 1 && xtn1.iir[3:1] == 3 && xtn1.lsr[3] == 1)
			`uvm_info(get_type_name(),"\n\n====================================================== FRAMING ERROR  SUCCESSFUL===========================================\n",UVM_LOW)
		
		//OVERRUN ERROR
		else if(xtn1.ier[2] == 1 && xtn1.iir[3:1] == 3 && xtn1.lsr[1] == 1)
			`uvm_info(get_type_name(),"\n\n====================================================== OVERRUN ERROR  SUCCESSFUL===========================================\n",UVM_LOW)
		
		//BREAK INTERRUPT 
		else if(xtn1.lcr[6] == 1 && xtn1.ier[2] == 1 && xtn1.iir[3:1] == 3 && xtn1.lsr[4] == 1)
			`uvm_info(get_type_name(),"\n\n====================================================== BREAK INTERRUPT SUCCESSFUL===========================================\n",UVM_LOW)
		
		//TIME OUT 
		else if(xtn1.fcr[7:6]!=xtn2.fcr[7:6])
			begin
				if(xtn1.iir[3:1] == 6)
					`uvm_info(get_type_name(),"\n\n====================================================== TIMEOUT OCCURED AT UART1 ===================================\n",UVM_LOW)
				if(xtn2.iir[3:1] == 6)
					`uvm_info(get_type_name(),"\n\n====================================================== TIMEOUT OCCURED AT UART2 ===================================\n",UVM_LOW)

			end
		//THR EMPTY
		else if(xtn1.ier[1] == 1 && xtn1.iir[3:1] == 1 && xtn1.lsr[5] == 1)
			`uvm_info(get_type_name(),"\n\n====================================================== THR EMPTY SUCCESSFUL ===========================================\n",UVM_LOW)
		 
		
		else
			`uvm_fatal(get_type_name(),"UART TEST_CASE UNSUCCESSFUL")
			

	endfunction
endclass
