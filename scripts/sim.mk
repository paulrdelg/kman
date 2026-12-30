
VMAP := vmap
VLIB := vlib
VCOM := vcom
VSIM := vsim

INI := config/config.ini
ARGS := -quiet -modelsimini $(INI)

.PHONY: clean build

clean:
	@clear
	@echo 'cleaning...'
	@rm -rf libs
	@rm -rf dut_lib

init:
	@echo 'initializing...'
	@mkdir -p libs
	@#$(VMAP) -c
	@$(VLIB) libs/dut_lib
	@$(VLIB) libs/tb_lib
	@$(VMAP) $(ARGS) dut_lib libs/dut_lib
	@$(VMAP) $(ARGS) tb_lib libs/tb_lib

build:
	@echo 'building...'
	$(VCOM) $(ARGS) -work dut_lib src/dut/por_sync.vhd
	$(VCOM) $(ARGS) -work dut_lib src/dut/dut_pkg.vhd
	$(VCOM) $(ARGS) -work dut_lib src/dut/top.vhd
	vlog -sv $(ARGS) -work tb_lib src/tb/clk_gen.sv
	vlog -sv $(ARGS) -work tb_lib src/tb/tb_top.sv

sim:
	$(VSIM) $(ARGS) -c tb_lib.tb_top -do "run -all; quit -f"

gui:
	$(VSIM) dut_lib.tb_top -do "add wave -r /*; run -all"
