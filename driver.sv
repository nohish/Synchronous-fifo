class driver;
    virtual fifo_if vif;
    mailbox gen2drv;
    function new(virtual fifo_if vif, mailbox gen2drv);
        this.vif = vif;
        this.gen2drv = gen2drv;
    endfunction
    task run();
        forever begin
            transaction tr;
            gen2drv.get(tr);
            @(posedge vif.clk);
            vif.wr_en <= tr.wr_en;
            vif.rd_en <= tr.rd_en;
            vif.wr_data <= tr.wr_data;
        end
    endtask
endclass
