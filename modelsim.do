# AstraRV ModelSim / QuestaSim simulation script
#
# Run from the repository root:
#   do modelsim.do
#
# The script compiles the RTL and testbench, starts the top-level testbench,
# adds the complete simulation hierarchy to the Wave window, and runs to finish.

# Create the default work library if it does not already exist.
if {![file exists work]} {
    vlib work
}

# Compile RTL and testbench sources.
vlog -sv rtl/core/*.sv
vlog -sv tb/core/*.sv

# Launch the integrated single-cycle CPU testbench.
vsim work.astrarv_single_cycle_cpu_tb

# Add all visible design and testbench signals to the Wave window.
add wave -r /*

# Execute the testbench.
run -all
