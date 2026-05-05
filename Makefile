.PHONY: all top top-wave imem imem-wave datapath datapath-wave flopr flopr-wave clean

all: top

top:
	$(MAKE) -C testbench/top-module build

top-wave:
	$(MAKE) -C testbench/top-module launch

imem:
	$(MAKE) -C testbench/imem build

imem-wave:
	$(MAKE) -C testbench/imem launch

datapath:
	$(MAKE) -C testbench/datapath build

datapath-wave:
	$(MAKE) -C testbench/datapath launch

flopr:
	$(MAKE) -C testbench/flopr build

flopr-wave:
	$(MAKE) -C testbench/flopr launch

clean:
	$(MAKE) -C testbench/top-module clean
	$(MAKE) -C testbench/imem clean
	$(MAKE) -C testbench/datapath clean
	$(MAKE) -C testbench/flopr clean