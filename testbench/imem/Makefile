
all: build launch

build:
	iverilog -o imem_tb.out imem_tb.v ../../src/imem.v
	vvp imem_tb.out

launch:
	gtkwave imem_tb.vcd

clean:
	rm -f imem_tb.out
	rm -f imem_tb.vcd