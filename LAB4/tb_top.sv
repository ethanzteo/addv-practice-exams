`timescale 1ns/1ns

//////////////////////
// Testbench
//////////////////////
module testbench;

    import tb_pkg::*;

    logic clk = 0;

    always begin
        #10 clk = ~clk;
    end

    dut_if dut_if_inst (clk);

    ripple_carry_adder_8bit dut_inst (
        .clk (clk),
        .a   (dut_if_inst.a),
        .b   (dut_if_inst.b),
        .c   (dut_if_inst.c)
    );

    // Testbench components
    mailbox #(transaction) txn_mail;
    driver     drv;
    monitor    mon;
    scoreboard sb;

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, testbench);
    end

    initial begin
        dut_if_inst.a = 0;
        dut_if_inst.b = 0;

        txn_mail = new();
        drv = new(dut_if_inst, 20);
        mon = new(dut_if_inst);
        sb  = new();
        mon.txn_mail = txn_mail;

        fork
            mon.run();
            sb.run();
        join_none

        drv.run();
        repeat (4) @(negedge clk);

        mon.report_coverage();
        sb.report();
        $finish;
    end

endmodule
