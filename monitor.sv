class monitor;
    virtual fifo_if vif;
    mailbox mon2scb;
    mailbox mon2cvg;
    
  function new(virtual fifo_if vif, mailbox mon2scb, mailbox mon2cvg);
        this.vif = vif;
        this.mon2scb = mon2scb;
        this.mon2cvg=mon2cvg;
    endfunction

    task run();
        forever begin
            @(posedge vif.clk);
            if (vif.wr_en || vif.rd_en) begin
                transaction tr = new();
                tr.wr_en = vif.wr_en;
                tr.rd_en = vif.rd_en;
                tr.wr_data = vif.wr_data;
                tr.rd_data = vif.rd_data;
                tr.full = vif.full;
                tr.empty = vif.empty;
                mon2scb.put(tr); 
              mon2cvg. put(tr) ;
              // Send to Scoreboard and Coverage
            end
        end
    endtask
endclass
