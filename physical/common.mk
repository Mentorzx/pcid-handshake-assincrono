PROJECT_ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))/..)

export DESIGN_NAME = asic_handshake
export VERILOG_FILES := $(sort $(wildcard $(PROJECT_ROOT)/rtl/*.sv))
export SDC_FILE := $(PROJECT_ROOT)/physical/handshake.sdc
export POST_FINAL_REPORT_TCL := $(PROJECT_ROOT)/physical/report_cdc.tcl

# Preserve the naming convention used by the register collections in the SDC.
export SYNTH_HIERARCHICAL = 0
export SYNTH_HIER_SEPARATOR = .
export SYNTH_REPEATABLE_BUILD = 1

export CORE_UTILIZATION = 30
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN = 5
export PLACE_DENSITY_LB_ADDON = 0.15

export WORK_HOME ?= $(PROJECT_ROOT)/build/physical
