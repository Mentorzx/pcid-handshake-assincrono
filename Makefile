SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
.DEFAULT_GOAL := sim

BUILD ?= build
IVERILOG ?= iverilog
VVP ?= vvp
YOSYS ?= yosys
ORFS_FLOW_HOME ?= $(HOME)/OpenROAD-flow-scripts/flow
PLATFORM ?= nangate45
NUM_CORES ?= 2
IVERILOG_FLAGS ?=
VVP_FLAGS ?=
SIM_ARGS ?=

RTL := $(sort $(wildcard rtl/*.sv))
TB := tb/tb_asic_handshake.sv
SIM := $(BUILD)/tb_asic_handshake.vvp

.PHONY: sim synth physical

$(SIM): $(RTL) $(TB)
	mkdir -p "$(BUILD)"
	$(IVERILOG) $(IVERILOG_FLAGS) -Wall -g2012 -s tb_asic_handshake -o "$@" $(RTL) $(TB)

sim: $(SIM)
	$(VVP) $(VVP_FLAGS) "$(SIM)" +vcd="$(BUILD)/asic_handshake.vcd" $(SIM_ARGS) | tee "$(BUILD)/simulacao.log"

synth:
	mkdir -p "$(BUILD)"
	$(YOSYS) -Q -T -l "$(BUILD)/yosys.log" \
		-p 'read_verilog -sv $(RTL); hierarchy -check -top asic_handshake' \
		-p 'synth -top asic_handshake; check -assert' \
		-p 'tee -o $(BUILD)/yosys-stat.txt stat -top asic_handshake' \
		-p 'tee -o $(BUILD)/yosys-stat.json stat -json -top asic_handshake' \
		-p 'write_verilog -noattr $(BUILD)/asic_handshake_generic.v' \
		-p 'write_json $(BUILD)/asic_handshake_generic.json' > /dev/null
	cat "$(BUILD)/yosys-stat.txt"

physical:
	test -f "physical/$(PLATFORM).mk"
	$(MAKE) -C "$(ORFS_FLOW_HOME)" \
		DESIGN_CONFIG="$(abspath physical/$(PLATFORM).mk)" \
		WORK_HOME="$(abspath $(BUILD)/physical)" NUM_CORES="$(NUM_CORES)" finish
