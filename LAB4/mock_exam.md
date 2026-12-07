In this practice exam, you will make modifications to the registered 8-bit adder and the SystemVerilog testbench from Lab 4. The design is a ripple-carry adder (built from half/full adders) that takes two 8-bit operands `a` and `b` and produces an 8-bit result `c`. The result is registered: the sum computed from the inputs present at a rising clock edge is available on `c` after that edge. The testbench is class-based (transaction, driver, monitor, scoreboard) and connects the monitor and scoreboard with a mailbox. The scoreboard uses a reference model written in C and called through DPI-C.

In the environment provided to you, you will see a folder called "exam". Inside it, you will see two folders:

1. Addv-labs: This folder has the sample/template code provided with all the labs during the course, and some more sample code on assertions, coverage and randomization. This folder also has the code for the design/testbench you will work on during this exam (sub-folder `LAB4`).

2. submit: This is the folder in which you will save the files to be graded (code and report)

This environment has the tools verilator and surfer installed. The Makefile inside the LAB4 folder has the commands for using these tools.

---

Open VS Code (click on the VSCodium icon on the Desktop or type "code ." in the terminal) and look around the code inside the sub-folder `LAB4`. The design and testbench should look familiar from Lab 4. Note which files hold the DUT, the interface, the testbench classes, the top-level testbench, and the C reference model.

Look at the Makefile. You will use the following targets:

make verilator -> To compile and simulate (this also writes waves.vcd)
make surfer -> To see waveforms
make clean -> To remove all temporary files (do not do this unless you absolutely have to. compiling from a clean space takes longer)

You need to make the following updates to the design and the verification code:

1. When you run the simulation by running 'make verilator', you'll see problems being reported. Make updates to the code to fix them. Assume the DUT is correct, fix the testbench. Note that fixing one problem may reveal another one. Keep going until all 20 randomly generated operand pairs are checked and the scoreboard reports no failures.

2. Add a subtract operation to the design. Add a 1-bit input `sub` to the adder: when `sub` is 0 the DUT computes a + b, and when `sub` is 1 it computes a - b. The result is still 8 bits wide (modulo 256) and is still registered, so the latency does not change. Keep the ripple-carry (full adder chain) structure; do not replace it with the `+` / `-` operators. Update the testbench accordingly: the interface, the transaction (the operation should be randomized), the driver, the monitor, the C reference model (`dpi.c`) and the DPI import that calls it, and the scoreboard.

3. Move the coverage code from inside the monitor into a separate coverage component (a new class in its own file, included in the package). The monitor should send each transaction to both the scoreboard and the coverage component. Then extend the coverage so that it tracks: (a) the value class of `a` (0, 1-254, 255), (b) the value class of `b` (0, 1-254, 255), (c) the operation (add/sub), and (d) whether the operation produced a carry-out (for add: a + b > 255) or a borrow (for sub: a < b), crossed with the operation. At the end of the simulation print a summary showing which bins were hit and the overall percentage of bins hit. If random stimulus with 20 transactions does not hit every bin, change the stimulus (for example, add a few directed corner-case transactions to the driver and/or increase the number of transactions) so that all the bins you defined are hit.

4. Update the scoreboard prints so that every checked transaction shows the operation, the two operands, the expected result and the observed result. All values should be printed in decimal.

5. Copy your updated code (with the Makefile) into the "submit" folder in the environment.

---

Now use Libre Office to create a file/report. The icon for this tool is available on the Desktop of the environment.

#1

Briefly describe the behavior of the updated design using a table that shows what happens from cycle 1 to cycle 4. Assume the driver applies a new operand pair and `sub` value on the falling edge before cycle 1's rising edge. Show: which cycle the inputs are sampled by the DUT, which cycle the result is first visible on `c`, and what the DUT's output holds while the next input is being applied. State whether a new input can be applied every cycle. (5 points)

| Cycle |	Behavior |
|   -   |      -     |
|   1   |	   ?     |
|   2   |	   ?     |
|   3   |	   ?     |
|   4   |	   ?     |




#2

Briefly describe the behavior of the updated testbench. Create a table with 3 rows and provide 1-2 line explanation for the following in each row: How does the checking happen (including when the monitor samples the inputs and the output and why), how does the stimulus get randomized, how is the coverage collected. (5 points)

|      -   | Explanation |
|      -   |   -  |
| Checking |	? |
| Stimulus |	? |
| Coverage |	? |




#3

Provide the following screenshots. To take a screenshot, click on the red icon next to Applications on the top left.

Show the code changes you made that fixed the errors.
Show the changes you made to the design to add the subtract operation, and the corresponding changes in the testbench and the C model.
Show the new coverage class and how the monitor connects to it.
Show the terminal output that has the new prints and the coverage summary.
Show a waveform (in Surfer) with at least one subtract operation, showing `a`, `b`, `sub` and `c`.

Save this report (in PDF format) in the "submit" folder in the environment.

---

Extra credit (5 additional points):

Add an assertion to the interface (`dut_if`) that independently checks the DUT's function: one clock cycle after a rising edge, `c` must equal the result of the operation that was applied at that edge. Show that the assertion is active by temporarily breaking the DUT (for example, ignoring `sub`) and capturing the assertion failure message, then restore the DUT.

Then, provide screenshots of the assertion code and the failure message. Clearly add a heading in the report called "Extra Credit".
