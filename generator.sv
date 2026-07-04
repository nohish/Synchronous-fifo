class generator;
    transaction tr;
    mailbox gen2drv;
    function new(mailbox gen2drv);
        this.gen2drv = gen2drv;
    endfunction
    task run();
    // 1. Force Fill
    repeat(16) begin
        tr = new();
        tr.wr_en = 1; tr.rd_en = 0; // Force Write
        tr.randomize();
        gen2drv.put(tr);
    end
    // 2. Then continue with normal random
    repeat(100) begin
        tr = new();
        tr.randomize();
        gen2drv.put(tr);
    end
endtask

endclass
