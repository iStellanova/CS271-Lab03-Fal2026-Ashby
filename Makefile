IVERILOG := iverilog
VVP := vvp

.PHONY: build sim clean

build:
	$(IVERILOG) -g2012 -Wall -I runtime/head -y runtime/src -s test_Educore runtime/src/*.v runtime/tests/*.v -o test_Pipeline.vvp

sim: build
	$(VVP) test_Pipeline.vvp +TEST_CASE=mystery.mem

clean:
	rm -f *.vvp *.vcd
