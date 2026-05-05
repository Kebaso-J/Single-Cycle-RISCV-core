
all: build launch

build:
	iverilog -o flopr_tb.out flopr_tb.v ../../src/flopr.v
	vvp flopr_tb.out

launch:
	gtkwave flopr_tb.vcd

clean:
	rm -f flopr_tb.out
	rm -f flopr_tb.vcd