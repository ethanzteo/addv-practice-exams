//////////////////////
// Driver
//////////////////////
// Drives one new random transaction on every falling clock edge.
class driver;

    virtual dut_if dut_vif;
    int            num_txns;

    function new(virtual dut_if dut_vif, int num_txns);
        this.dut_vif  = dut_vif;
        this.num_txns = num_txns;
    endfunction

    task run();
        transaction txn;
        repeat (num_txns) begin
            txn = new();
            if (!txn.randomize()) $fatal(1, "Randomization failed");
            @(negedge dut_vif.clk);
            dut_vif.a = txn.a;
            dut_vif.b = txn.b;
        end
    endtask

endclass
