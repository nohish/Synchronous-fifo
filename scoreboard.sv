class scoreboard;
    mailbox mon2scb;
    bit [7:0] ref_fifo[$]; // The 'Golden Model' Queue

    function new(mailbox mon2scb);
        this.mon2scb = mon2scb;
    endfunction

    task run();
        transaction tr;
        forever begin
            mon2scb.get(tr);
            if (tr.wr_en && !tr.full) ref_fifo.push_back(tr.wr_data);
            if (tr.rd_en && !tr.empty) begin
                bit [7:0] expected = ref_fifo.pop_front();
                if (tr.rd_data !== expected) 
                    $error("Data Mismatch! Expected: %h, Got: %h", expected, tr.rd_data);
            end
        end
    endtask
endclass
