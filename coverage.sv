class fifo_coverage;
    transaction tr;
  mailbox mon2cvg;
    covergroup cg; //with function sample(transaction tr);
        cp_full:  coverpoint tr.full;
        cp_empty: coverpoint tr.empty;
        cp_wr_en: coverpoint tr.wr_en;
        cp_rd_en: coverpoint tr.rd_en;
       // cross_states: cross tr.wr_en, tr.rd_en, tr.full, tr.empty;
      option.per_instance=1;
    endgroup

  function new(mailbox mon2cvg); 
    this.mon2cvg= mon2cvg;
    cg = new(); 
  endfunction
  task run() ;
    $display("coverage") ;
   forever begin
     mon2cvg.get(tr) ;
     cg.sample() ;
   end
  endtask
endclass
