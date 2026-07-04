program test(fifo_if vif);
    environment env;
    initial begin
        env = new(vif);
        env.run();
        #1000 $finish;
    end
endprogram
