class transaction;
    rand bit wr_en, rd_en;
    rand bit [7:0] wr_data;
  bit [7:0] rd_data;
    bit full, empty;

    // Force occasional bursts of writes to hit the 'full' state
    constraint c_fill {
        wr_en dist {1 := 80, 0 := 20}; 
        rd_en dist {1 := 20, 0 := 80};
    }
endclass
