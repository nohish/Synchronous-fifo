// Code your testbench here
// or browse Examples
`include "interface.sv"
`include "transaction.sv"
`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"
`include "coverage.sv"
`include "environment.sv"
`include "test.sv"
module top;
    logic clk = 0;
    always #5 clk = ~clk;

    fifo_if vif(clk);
    
    // Instantiate DUT
  sync_fifo dut(.clk(vif.clk), 
                .rst_n(vif.rst_n), 
                .wr_en(vif.wr_en), 
                .wr_data(vif.wr_data), 
                .rd_en(vif.rd_en), 
                .rd_data(vif.rd_data), 
                .full(vif.full), 
                .empty(vif.empty) ); 

    // Instantiate Program block
    test t1(vif);
    
    initial begin
        vif.rst_n = 0; #20 vif.rst_n = 1;
      $dumpfile("dump.vcd") ;
      $dumpvars(1) ;
    end
endmodule
