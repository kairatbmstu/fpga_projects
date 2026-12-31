# Usage: make sim TOP=<testbench module>   |  make wave  |  make lint  |  make clean
TOP  ?= tb
RTL  := $(wildcard rtl/*.sv)
TB   := $(wildcard tb/*.sv)
WAVE ?= $(firstword $(wildcard *.vcd))

sim:
	mkdir -p build
	iverilog -g2012 -s $(TOP) -o build/sim.vvp $(RTL) $(TB)
	vvp build/sim.vvp

wave:
	surfer $(WAVE)

lint:
	verilator --lint-only -Wall $(RTL)

clean:
	rm -rf build obj_dir *.vcd

.PHONY: sim wave lint clean
