class environment;
    generator gen;
    driver    drv;
    monitor   mon;
    scoreboard scb;
    fifo_coverage cvg;
    mailbox m1, m2, m3;
    virtual fifo_if vif;

    function new(virtual fifo_if vif);
        this.vif = vif;
        m1 = new(); // Generator to Driver
        m2 = new(); // Monitor to Scoreboard
      m3 = new() ;
        
        gen = new(m1);
        drv = new(vif, m1);
      mon = new(vif, m2, m3);
        scb = new(m2);
      cvg =new(m3) ;
    endfunction

    task run();
        fork
            gen.run();
            drv.run();
            mon.run();
            scb.run();
          cvg.run() ;
        join_any
    endtask
endclass
