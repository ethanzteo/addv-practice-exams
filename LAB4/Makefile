# Usage:
#   make verilator   -> compile and simulate (writes waves.vcd)
#   make surfer      -> open waves.vcd in Surfer
#   make clean       -> remove generated files

VERILATOR ?= verilator
SURFER    ?= surfer
TB_TOP     = testbench
WAVE_FILE  = waves.vcd

SRCS = rca.sv dut_if.sv tb_pkg.sv tb_top.sv dpi.c

.PHONY: verilator surfer clean

verilator:
	$(VERILATOR) --binary --timing --trace --assert --coverage-user --sv -j 4 \
		-Wno-fatal -Wno-WIDTHEXPAND -Wno-WIDTHTRUNC -Wno-lint -Wno-UNUSEDSIGNAL \
		--top-module $(TB_TOP) -I. $(SRCS)
	VERILATOR_SOLVER="z3 --in" ./obj_dir/V$(TB_TOP)

surfer:
	$(SURFER) $(WAVE_FILE)

clean:
	rm -rf obj_dir $(WAVE_FILE) coverage.dat *.log
