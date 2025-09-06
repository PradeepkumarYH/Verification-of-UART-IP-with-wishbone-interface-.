class uart_seqs_base extends uvm_sequence #(uart_xtn);
	
	`uvm_object_utils(uart_seqs_base)
	
	function new(string name = "uart_seqs_base");
		super.new(name);
	endfunction

endclass

//=============================================== FULL DUPLEX =========================================

class full_duplex1 extends uart_seqs_base;
	
	`uvm_object_utils(full_duplex1)

	function new(string name = "full_duplex1");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);
		
		// divisor value for uart1 is 326 in binary it is 1_01000110 so wb_we_i need to set msb as 0000_0001 and lsb as 0100_0110 .
		//STEP 2 set DLR MSB as 8'b0000_0001;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b010001101
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b01000110;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);

		// STEP 6 to enable rx wb_dat_i enable interrupt IER[0]=1
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd50;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
		
		//STEP 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 2)
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd0;wb_we_i == 1'b0;})
					finish_item(req);
				end
	    end
	endtask
endclass

class full_duplex2 extends uart_seqs_base;
	
	`uvm_object_utils(full_duplex2)

	function new(string name = "full_duplex2");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);

		// divisor value for uart1 is 163 
		//STEP 2 set DLR MSB as 8'b0000_0000;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000000;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b10100011
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b10100011;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER[0]=1
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd100;})//user defined wb_dat_i 
			finish_item(req);
		
		//step 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			//$display("iir is %0b",req.iir);

		// step 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 2)
			begin	
				start_item(req);
				assert(req.randomize() with  {wb_adr_i == 3'd0;wb_we_i == 1'b0;})
				finish_item(req);
			end
	    end
	endtask
endclass

//=============================================== HALF DUPLEX =========================================


class half_duplex1 extends uart_seqs_base;

	`uvm_object_utils(half_duplex1)
		
	function new(string name = "half_duplex1");
		super.new(name);
	endfunction	
	
	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);
	
		// divisor value for uart1 is 326 in binary it is 1_01000110 so wb_we_i need to set msb as 0000_0001 and lsb as 0100_0110 .
		//STEP 2 set DLR MSB as 8'b0000_0001;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b010001101
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b01000110;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER[0]=1
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd20;})	//user defined wb_dat_i 
			finish_item(req);
		
		/*
		//since I AM USING HALF DUPLEX I DON'T NEED TO READ HERE
		//step 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			//$display("iir is %0b",req.iir);

		// step 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 2)
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd0;wb_we_i == 1'b0;})
					finish_item(req);
				end */
	    end
	endtask
endclass

class half_duplex2 extends uart_seqs_base;

	`uvm_object_utils(half_duplex2)
		
	function new(string name = "half_duplex2");
		super.new(name);
	endfunction	
	
	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);

		// divisor value for uart1 is 163 in binary it is  .
		//STEP 2 set DLR MSB as 8'b0000_0000;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000000;})
			finish_item(req);
	
		// STEP 3 set DLR LSB as 8'b10100011
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b10100011;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
		
		// STEP 6 to enable rx wb_dat_i enable interrupt IER[0]=1
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);
		
		/* 	
		//since HALF DUPLEX I WON'T BE WRITING IN THR FIFO
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd0;})	//user defined wb_dat_i 
			finish_item(req); 
		 */
		
		//step 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			

		// step 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 2)
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd0;wb_we_i == 1'b0;})
					finish_item(req);
				end 
  	    end
	endtask
endclass

//=============================================== LOOPBACK MODE =========================================

class loopback1 extends uart_seqs_base;
	
	`uvm_object_utils(loopback1)

	function new(string name = "loopback1");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
			
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);
		
		// divisor value for uart1 is 326 in binary it is 1_01000110 so wb_we_i need to set msb as 0000_0001 and lsb as 0100_0110 .
		//STEP 2 set DLR MSB as 8'b0000_0001;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);

		//STEP 3 set DLR LSB as 8'b01000110
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b01000110;})
			finish_item(req);
	 
		//STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		//STEP 6 TO ENABLE LOOPBACK MCR[4] == 1 
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd4;wb_we_i == 1'b1;wb_dat_i == 8'b00010000;})
			finish_item(req);
	
		//STEP 7  TO enable rx wb_dat_i enable interrupt IER[0]=1
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);
	
		//STEP 8 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd50;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 9 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
	
		//STEP 10 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 2)
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd0;wb_we_i == 1'b0;})
					finish_item(req);
				end
	    end
	endtask
endclass

class loopback2 extends uart_seqs_base;
	
	`uvm_object_utils(loopback2)

	function new(string name = "loopback2");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);

		// divisor value for uart1 is 163 in binary it is  .
		//STEP 2 set DLR MSB as 8'b0000_0000;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000000;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b10100011
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b10100011;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);
	
		//STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		//STEP 6 TO ENABLE LOOPBACK MCR[4] == 1
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd4;wb_we_i == 1'b1;wb_dat_i == 8'b00010000;})
			finish_item(req);
		
		// STEP 7 to enable rx wb_dat_i enable interrupt IER[0]=1
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);
	
		//STEP 8 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd100;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 9 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			//$display("iir is %0b",req.iir);

		//STEP 10 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 2)
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd0;wb_we_i == 1'b0;})
					finish_item(req);
				end
	    end
	endtask
endclass

//=============================================== 4 PARIITY CHECK ERROR =========================================

class paritycheck1 extends uart_seqs_base;
	
	`uvm_object_utils(paritycheck1)

	function new(string name = "paritycheck1");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);
		
		//divisor value for uart1 is 326 in binary it is 1_01000110 so wb_we_i need to set msb as 0000_0001 and lsb as 0100_0110 .	
		//STEP 2 set DLR MSB as 8'b0000_0001;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);

		//STEP 3 set DLR LSB as 8'b010001101
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b01000110;})
			finish_item(req);
	 
		//STEP 4 set LCR[7] = 0 to turn off DLR; LCR[1:0]=11 => 8 bit; LCR [4] =0 for odd partiy;  LCR[3] = 1 for enabling parity
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00001011;})
			finish_item(req);

	
		//STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		//STEP 6 to enable rx wb_dat_i enable interrupt IER == 4 TO RECEIVE LINE STATUS INTERRUPT
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000100;})
			finish_item(req);
	
		//STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd50;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
	
		//STEP 9 To recieve the wb_dat_o into LSR REGISTER
			if(req.iir [3:1] == 3) // rx line status , interrupt source parity
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;}) // reading LSR 
					finish_item(req);
				end
	    end
	endtask
endclass

class paritycheck2 extends uart_seqs_base;
	
	`uvm_object_utils(paritycheck2)

	function new(string name = "paritycheck2");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);

		// divisor value for uart1 is 163 in binary it is  .
		//STEP 2 set DLR MSB as 8'b0000_0000;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000000;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b10100011
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b10100011;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit; LCR[3] to enable parity , LCR[4]=1 for even parity;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00011011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
		
		// STEP 6 to enable rx wb_dat_i enable interrupt IER=4
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000100;})
			finish_item(req);
		
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd100;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			//$display("iir is %0b",req.iir);

		//STEP 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 3) //rx line status interrupt source parity
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;})
					finish_item(req);
				end
	    end
	endtask
endclass

//=============================================== 5 FRAMING ERROR =========================================

class framing1 extends uart_seqs_base;
	
	`uvm_object_utils(framing1)

	function new(string name = "framing1");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);
		
		// divisor value for uart1 is 326 in binary it is 1_01000110 so wb_we_i need to set msb as 0000_0001 and lsb as 0100_0110 .	
		//STEP 2 set DLR MSB as 8'b0000_0001;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 1;wb_we_i == 1'b1;wb_dat_i == 8'b0000_0001;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b01000110
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b0100_0110;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR; LCR[1:0]=11 => 8 bit; %%%%%%%%%%%%%%%%%%%%%%%%%%% FRAMING IS IN LCR 
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b0000_0111;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b0000_0110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER == 4 TO RECEIVE LINE STATUS INTERRUPT
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b0000_0100;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd15;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 2;wb_we_i == 0;})
			finish_item(req);
			get_response(req);
			
	
		//STEP 9 To recieve the wb_dat_o into LSR REGISTER
			if(req.iir [3:1] == 3) // rx line status , interrupt source FRAMING
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;}) // reading LSR 
					finish_item(req);
				end
	    end
	endtask
endclass

class framing2 extends uart_seqs_base;
	
	`uvm_object_utils(framing2)

	function new(string name = "framing2");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3;wb_we_i == 1'b1;wb_dat_i == 8'b1000_0000;})
			finish_item(req);
	
		// divisor value for uart1 is 163 in binary it is  .
		//STEP 2 set DLR MSB as 8'b0000_0000;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000000;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b10100011
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b1010_0011;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=10 => 7 bit; %%%%%%%%%%%%%%%%%%%%%%%%%%% FRAMING IS IN LCR
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3;wb_we_i == 1'b1;wb_dat_i == 8'b0000_0110;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		//STEP 6 to enable rx wb_dat_i enable interrupt IER=4
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000100;})
			finish_item(req);
	
		//STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd10;})//user defined wb_dat_i 
			finish_item(req);
			
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			$display("iir is %0b",req.iir);

		//STEP 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 3'b011) //rx line status interrupt source FRAMING
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;})
					finish_item(req);
				end
				
	    end
	endtask
endclass

//=============================================== 6 OVERRUN ERROR =========================================


class overrun1 extends uart_seqs_base;
	
	`uvm_object_utils(overrun1)

	function new(string name = "overrun1");
		super.new(name);
	endfunction

	task body();	
	    begin

			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);
		
		// divisor value for uart1 is 326 in binary it is 1_01000110 so wb_we_i need to set msb as 0000_0001 and lsb as 0100_0110 .	
		//STEP 2 set DLR MSB as 8'b0000_0001;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b010001101
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b01000110;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR; LCR[1:0]=11 => 8 bit;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER == 4 TO RECEIVE LINE STATUS INTERRUPT
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 4;})
			finish_item(req);
	
		//STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1; repeat for more than 15 time to get OVERRUN ERROR
			repeat(20)
				begin
					start_item(req);
					assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd50;})//user defined wb_dat_i 
					finish_item(req);
				end
			
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 2;wb_we_i == 0;})
			finish_item(req);
			get_response(req);
	
		//STEP 9 To recieve the wb_dat_o into LSR REGISTER
			if(req.iir [3:1] == 3) // rx line status , interrupt source parity
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;}) // reading LSR 
					finish_item(req);
				end
		end
	endtask
endclass

class overrun2 extends uart_seqs_base;
	
	`uvm_object_utils(overrun2)

	function new(string name = "overrun2");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);

		// divisor value for uart1 is 163 in binary it is  .
		//STEP 2 set DLR MSB as 8'b0000_0000;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000000;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b10100011
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b10100011;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit; LCR[3] to enable parity , LCR[4]=1 for even parity;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER=4
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000100;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			repeat(20) // for OVERRUN 
				begin
					start_item(req);
					assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd100;})//user defined wb_dat_i 
					finish_item(req);
				end
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			//$display("iir is %0b",req.iir);

		//STEP 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 3) //rx line status interrupt source parity
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;})
					finish_item(req);
				end
	    end
	endtask
endclass

//=============================================== 7 BREAK INTERRUPT =========================================

class break_interrupt1 extends uart_seqs_base;
	
	`uvm_object_utils(break_interrupt1)

	function new(string name = "break_interrupt1");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
			
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);
		
		// divisor value for uart1 is 326 in binary it is 1_01000110 so wb_we_i need to set msb as 0000_0001 and lsb as 0100_0110 .	
		//STEP 2 set DLR MSB as 8'b0000_0001;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);
	
		// STEP 3 set DLR LSB as 8'b010001101
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b01000110;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR; LCR[1:0]=11 => 8 bit;  LCR[6] == 1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b01000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER == 4 TO RECEIVE LINE STATUS INTERRUPT
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000100;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd20;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 2;wb_we_i == 0;})
			finish_item(req);
			get_response(req);
	
		//STEP 9 To recieve the wb_dat_o into LSR REGISTER
			if(req.iir [3:1] == 3) // rx line status , interrupt source break interrupt
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;}) // reading LSR 
					finish_item(req);
				end
	    end
	endtask
endclass

class break_interrupt2 extends uart_seqs_base;
	
	`uvm_object_utils(break_interrupt2)

	function new(string name = "break_interrupt2");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);

		// divisor value for uart1 is 163 in binary it is  .
		//STEP 2 set DLR MSB as 8'b0000_0000;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000000;})
			finish_item(req);	

		// STEP 3 set DLR LSB as 8'b10100011
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b10100011;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=10 => 7 bit; LCR[6] == 1 => BREAK INTERRUPT
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b01000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER=4
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000100;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd10;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			//$display("iir is %0b",req.iir);
	
		//STEP 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 3) //rx line status interrupt source FRAMING
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;})
					finish_item(req);
				end
		end
	endtask
endclass

//=============================================== 8 TIME OUT =========================================

class timeout1 extends uart_seqs_base;
	
	`uvm_object_utils(timeout1)

	function new(string name = "timeout1");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
			
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);
		
		// divisor value for uart1 is 326 in binary it is 1_01000110 so wb_we_i need to set msb as 0000_0001 and lsb as 0100_0110 .
		//STEP 2 set DLR MSB as 8'b0000_0001;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);

		//STEP 3 set DLR LSB as 8'b010001101
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b01000110;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);	

	
		// STEP 5 to clear and reset thr and rcb fifos FOR TIMEOUT1 FCR[2:1] == 11; FCR[7:6] == 00 => 1 BYTE
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER=4 FOR TIMEOUT
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000100;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd10;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
		
		//STEP 9 To recieve the wb_dat_o into RCB FIFO IIR[3:1] FOR TIMEOUT INDICATION AND READ RCB
			if(req.iir [3:1] == 6)
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd0;wb_we_i == 1'b0;})
					finish_item(req);
				end
	    end
	endtask
endclass

class timeout2 extends uart_seqs_base;
	
	`uvm_object_utils(timeout2)

	function new(string name = "timeout2");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);

		// divisor value for uart1 is 163 in binary it is  .
		//STEP 2 set DLR MSB as 8'b0000_0000;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000000;})
			finish_item(req);
	
		// STEP 3 set DLR LSB as 8'b10100011
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b10100011;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=11 => 8 bit;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);
	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11; FCR[7:6] AS 01 FOR 4 BYTE
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b01000110;})
			finish_item(req);
	
		//STEP 6 to enable rx wb_dat_i enable interrupt IER = 4
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000100;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd20;})//user defined wb_dat_i 
			finish_item(req);
		
		//step 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			//$display("iir is %0b",req.iir);

		// step 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 6)
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd0;wb_we_i == 1'b0;})
					finish_item(req);
				end
	    end
	endtask
endclass

//=============================================== 8 THR EMPTY =========================================

class thr_empty1 extends uart_seqs_base;
	
	`uvm_object_utils(thr_empty1)

	function new(string name = "thr_empty1");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);
		
		// divisor value for uart1 is 326 in binary it is 1_01000110 so wb_we_i need to set msb as 0000_0001 and lsb as 0100_0110 .	
		//STEP 2 set DLR MSB as 8'b0000_0001;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000001;})
			finish_item(req);

		// STEP 3 set DLR LSB as 8'b010001101
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b01000110;})
			finish_item(req);
	 
		//STEP 4 set LCR[7] = 0 to turn off DLR; LCR[1:0]=11 => 8 bit;  LCR[6] == 1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);

	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER=2; THR EMPTY
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000010;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd20;})//user defined wb_dat_i 
			finish_item(req);
			
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 2;wb_we_i == 0;})
			finish_item(req);
			get_response(req);
		
		//STEP 9 To recieve the wb_dat_o into LSR REGISTER
			if(req.iir [3:1] == 1) // rx line status , interrupt source break interrupt
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;}) // reading LSR 
					finish_item(req);
				end
	    end
	endtask
endclass

class thr_empty2 extends uart_seqs_base;
	
	`uvm_object_utils(thr_empty2)

	function new(string name = "thr_empty2");
		super.new(name);
	endfunction

	task body();	
	    begin
			uart_xtn req = uart_xtn::type_id::create("req");
		
		//STEP 1 to load divisor value into DLR ,make DLR enable,wb_we_i need LCR[7]=1, when LCR 7th bit is high DLR is enabled	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b10000000;})
			finish_item(req);

		// divisor value for uart1 is 163 in binary it is  .
		//STEP 2 set DLR MSB as 8'b0000_0000;	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000000;})
			finish_item(req);

		//STEP 3 set DLR LSB as 8'b10100011
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'b10100011;})
			finish_item(req);
	 
		// STEP 4 set LCR[7] = 0 to turn off DLR and LCR[1:0]=10 => 7 bit; 
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd3;wb_we_i == 1'b1;wb_dat_i == 8'b00000011;})
			finish_item(req);
	
	
		// STEP 5 to clear and reset thr and rcb fifos FCR (wb_adr_i = 2) FCR[2:1] == 11;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b1;wb_dat_i == 8'b00000110;})
			finish_item(req);
	
		// STEP 6 to enable rx wb_dat_i enable interrupt IER=2; THR EMPTY 	
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd1;wb_we_i == 1'b1;wb_dat_i == 8'b00000010;})
			finish_item(req);
	
		// STEP 7 to write into THR fifo wb_adr_i = 1;wb_we_i=1;
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd0;wb_we_i == 1'b1;wb_dat_i == 8'd10;})//user defined wb_dat_i 
			finish_item(req);
		
		//STEP 8 IIR Interrupt Identification Register to recieve int_o signal
			start_item(req);
			assert(req.randomize() with {wb_adr_i == 3'd2;wb_we_i == 1'b0;})
			finish_item(req);
			get_response(req);
			//$display("iir is %0b",req.iir);

		//STEP 9 To recieve the wb_dat_o into RCB FIFO
			if(req.iir [3:1] == 1) //rx line status interrupt source FRAMING
				begin	
					start_item(req);
					assert(req.randomize() with  {wb_adr_i == 3'd5;wb_we_i == 1'b0;})
					finish_item(req);
				end
	    end
	endtask
endclass
