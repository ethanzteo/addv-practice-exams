//////////////////////
// Monitor
//////////////////////
// Samples the inputs on each rising edge and the output that the DUT produces
// for those inputs, then forwards the transaction to the scoreboard.
// Also collects a small amount of coverage on the observed operands.
class monitor;

    virtual dut_if         dut_vif;
    mailbox #(transaction) txn_mail;
    transaction            txn;

    // Simple hit counters
    int total_txns;
    int a_zero_hits, a_max_hits;
    int b_zero_hits, b_max_hits;

    function new(virtual dut_if dut_vif);
        this.dut_vif = dut_vif;
    endfunction

    function void sample_coverage(transaction t);
        total_txns++;
        if (t.a == 8'd0)   a_zero_hits++;
        if (t.a == 8'd255) a_max_hits++;
        if (t.b == 8'd0)   b_zero_hits++;
        if (t.b == 8'd255) b_max_hits++;
    endfunction

    function void report_coverage();
        $display("Coverage: txns=%0d a==0:%0d a==255:%0d b==0:%0d b==255:%0d",
                 total_txns, a_zero_hits, a_max_hits, b_zero_hits, b_max_hits);
    endfunction

    task run();
        forever begin
            @(posedge dut_vif.clk);
            txn = new();
            txn.a = dut_vif.a;
            txn.b = dut_vif.b;
            txn.c = dut_vif.c;
            sample_coverage(txn);
            txn_mail.put(txn);
        end
    endtask

endclass
