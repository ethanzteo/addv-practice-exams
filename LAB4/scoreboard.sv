//////////////////////
// Scoreboard
//////////////////////
import "DPI-C" function int add(int a, int b);

class scoreboard;

    mailbox #(transaction) txn_mail = new();
    transaction            txn;
    int                    expected_result;
    int                    num_checked;
    int                    num_failed;

    function new();
    endfunction

    task run();
        forever begin
            txn_mail.get(txn);
            // reference model (C function through DPI-C)
            expected_result = add(txn.a, txn.b);
            num_checked++;
            if (expected_result != txn.c) begin
                num_failed++;
                $error("Failed. Time = %0t, Expected = %0d, Observed = %0d", $time, expected_result, txn.c);
            end
            else
                $display("Passed. Time = %0t, Expected = %0d, Observed = %0d", $time, expected_result, txn.c);
        end
    endtask

    function void report();
        $display("Scoreboard: checked=%0d failed=%0d", num_checked, num_failed);
        if (num_checked == 0)
            $error("Scoreboard did not check any transactions");
    endfunction

endclass
