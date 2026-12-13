transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/microblaze_v11_0_12
vlib riviera/xil_defaultlib
vlib riviera/lmb_v10_v3_0_13
vlib riviera/lmb_bram_if_cntlr_v4_0_23
vlib riviera/blk_mem_gen_v8_4_7
vlib riviera/axi_lite_ipif_v3_0_4
vlib riviera/mdm_v3_2_25
vlib riviera/lib_cdc_v1_0_2
vlib riviera/proc_sys_reset_v5_0_14
vlib riviera/interrupt_control_v3_1_5
vlib riviera/axi_gpio_v2_0_31
vlib riviera/generic_baseblocks_v2_1_1
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/axi_register_slice_v2_1_29
vlib riviera/fifo_generator_v13_2_9
vlib riviera/axi_data_fifo_v2_1_28
vlib riviera/axi_crossbar_v2_1_30
vlib riviera/util_vector_logic_v2_0_3
vlib riviera/lib_pkg_v1_0_3
vlib riviera/lib_srl_fifo_v1_0_3
vlib riviera/axi_uartlite_v2_0_33
vlib riviera/xlconstant_v1_1_8
vlib riviera/smartconnect_v1_0
vlib riviera/axi_vip_v1_1_15

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap microblaze_v11_0_12 riviera/microblaze_v11_0_12
vmap xil_defaultlib riviera/xil_defaultlib
vmap lmb_v10_v3_0_13 riviera/lmb_v10_v3_0_13
vmap lmb_bram_if_cntlr_v4_0_23 riviera/lmb_bram_if_cntlr_v4_0_23
vmap blk_mem_gen_v8_4_7 riviera/blk_mem_gen_v8_4_7
vmap axi_lite_ipif_v3_0_4 riviera/axi_lite_ipif_v3_0_4
vmap mdm_v3_2_25 riviera/mdm_v3_2_25
vmap lib_cdc_v1_0_2 riviera/lib_cdc_v1_0_2
vmap proc_sys_reset_v5_0_14 riviera/proc_sys_reset_v5_0_14
vmap interrupt_control_v3_1_5 riviera/interrupt_control_v3_1_5
vmap axi_gpio_v2_0_31 riviera/axi_gpio_v2_0_31
vmap generic_baseblocks_v2_1_1 riviera/generic_baseblocks_v2_1_1
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap axi_register_slice_v2_1_29 riviera/axi_register_slice_v2_1_29
vmap fifo_generator_v13_2_9 riviera/fifo_generator_v13_2_9
vmap axi_data_fifo_v2_1_28 riviera/axi_data_fifo_v2_1_28
vmap axi_crossbar_v2_1_30 riviera/axi_crossbar_v2_1_30
vmap util_vector_logic_v2_0_3 riviera/util_vector_logic_v2_0_3
vmap lib_pkg_v1_0_3 riviera/lib_pkg_v1_0_3
vmap lib_srl_fifo_v1_0_3 riviera/lib_srl_fifo_v1_0_3
vmap axi_uartlite_v2_0_33 riviera/axi_uartlite_v2_0_33
vmap xlconstant_v1_1_8 riviera/xlconstant_v1_1_8
vmap smartconnect_v1_0 riviera/smartconnect_v1_0
vmap axi_vip_v1_1_15 riviera/axi_vip_v1_1_15

vlog -work xilinx_vip  -incr "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"C:/Programas/Vivadou/Vivado/2023.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/Programas/Vivadou/Vivado/2023.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"C:/Programas/Vivadou/Vivado/2023.2/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work microblaze_v11_0_12 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f557/hdl/microblaze_v11_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/system/ip/system_microblaze_0_0/sim/system_microblaze_0_0.vhd" \

vcom -work lmb_v10_v3_0_13 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ae24/hdl/lmb_v10_v3_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/system/ip/system_dlmb_v10_0/sim/system_dlmb_v10_0.vhd" \
"../../../bd/system/ip/system_ilmb_v10_0/sim/system_ilmb_v10_0.vhd" \

vcom -work lmb_bram_if_cntlr_v4_0_23 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/1ca4/hdl/lmb_bram_if_cntlr_v4_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/system/ip/system_dlmb_bram_if_cntlr_0/sim/system_dlmb_bram_if_cntlr_0.vhd" \
"../../../bd/system/ip/system_ilmb_bram_if_cntlr_0/sim/system_ilmb_bram_if_cntlr_0.vhd" \

vlog -work blk_mem_gen_v8_4_7  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/3c0c/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_lmb_bram_0/sim/system_lmb_bram_0.v" \

vcom -work axi_lite_ipif_v3_0_4 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/66ea/hdl/axi_lite_ipif_v3_0_vh_rfs.vhd" \

vcom -work mdm_v3_2_25 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/347d/hdl/mdm_v3_2_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/system/ip/system_mdm_1_0/sim/system_mdm_1_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_clk_wiz_1_0/system_clk_wiz_1_0_clk_wiz.v" \
"../../../bd/system/ip/system_clk_wiz_1_0/system_clk_wiz_1_0.v" \

vcom -work lib_cdc_v1_0_2 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_14 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/408c/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/system/ip/system_rst_clk_wiz_1_100M_0/sim/system_rst_clk_wiz_1_100M_0.vhd" \

vcom -work interrupt_control_v3_1_5 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/d8cc/hdl/interrupt_control_v3_1_vh_rfs.vhd" \

vcom -work axi_gpio_v2_0_31 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/6fbe/hdl/axi_gpio_v2_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/system/ip/system_axi_gpio_0_0/sim/system_axi_gpio_0_0.vhd" \
"../../../bd/system/ip/system_axi_gpio_1_0/sim/system_axi_gpio_1_0.vhd" \

vlog -work generic_baseblocks_v2_1_1  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/10ab/hdl/generic_baseblocks_v2_1_vl_rfs.v" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_29  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ff9f/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work fifo_generator_v13_2_9  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ac72/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_9 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_9  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ac72/hdl/fifo_generator_v13_2_rfs.v" \

vlog -work axi_data_fifo_v2_1_28  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/279e/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_crossbar_v2_1_30  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/fb47/hdl/axi_crossbar_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_xbar_0/sim/system_xbar_0.v" \

vlog -work util_vector_logic_v2_0_3  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/5e7b/hdl/util_vector_logic_v2_0_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_reset_inv_0_0/sim/system_reset_inv_0_0.v" \

vcom -work lib_pkg_v1_0_3 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/56d9/hdl/lib_pkg_v1_0_rfs.vhd" \

vcom -work lib_srl_fifo_v1_0_3 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/02c4/hdl/lib_srl_fifo_v1_0_rfs.vhd" \

vcom -work axi_uartlite_v2_0_33 -93  -incr \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/df48/hdl/axi_uartlite_v2_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/system/ip/system_axi_uartlite_0_0/sim/system_axi_uartlite_0_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_ctrl_addr_decode.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_ctrl_read.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_ctrl_reg.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_ctrl_reg_bank.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_ctrl_top.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_ctrl_write.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_ar_channel.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_aw_channel.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_b_channel.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_cmd_arbiter.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_cmd_fsm.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_cmd_translator.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_fifo.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_incr_cmd.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_r_channel.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_simple_fifo.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_wrap_cmd.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_wr_cmd_fsm.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_axi_mc_w_channel.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_axic_register_slice.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_axi_register_slice.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_axi_upsizer.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_a_upsizer.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_carry_and.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_carry_latch_and.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_carry_latch_or.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_carry_or.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_command_fifo.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_comparator.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_comparator_sel.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_comparator_sel_static.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_r_upsizer.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/axi/mig_7series_v4_2_ddr_w_upsizer.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/clocking/mig_7series_v4_2_clk_ibuf.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/clocking/mig_7series_v4_2_infrastructure.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/clocking/mig_7series_v4_2_iodelay_ctrl.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/clocking/mig_7series_v4_2_tempmon.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_arb_mux.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_arb_row_col.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_arb_select.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_bank_cntrl.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_bank_common.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_bank_compare.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_bank_mach.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_bank_queue.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_bank_state.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_col_mach.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_mc.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_rank_cntrl.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_rank_common.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_rank_mach.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/controller/mig_7series_v4_2_round_robin_arb.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ecc/mig_7series_v4_2_ecc_buf.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ecc/mig_7series_v4_2_ecc_dec_fix.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ecc/mig_7series_v4_2_ecc_gen.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ecc/mig_7series_v4_2_ecc_merge_enc.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ecc/mig_7series_v4_2_fi_xor.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ip_top/mig_7series_v4_2_memc_ui_top_axi.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ip_top/mig_7series_v4_2_mem_intfc.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_byte_group_io.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_byte_lane.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_calib_top.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_if_post_fifo.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_mc_phy.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_mc_phy_wrapper.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_of_pre_fifo.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_4lanes.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_ck_addr_cmd_delay.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_dqs_found_cal.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_dqs_found_cal_hr.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_init.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_ocd_cntlr.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_ocd_data.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_ocd_edge.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_ocd_lim.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_ocd_mux.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_ocd_po_cntlr.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_ocd_samp.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_oclkdelay_cal.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_prbs_rdlvl.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_rdlvl.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_tempmon.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_top.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_wrcal.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_wrlvl.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_phy_wrlvl_off_delay.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_ddr_prbs_gen.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_poc_cc.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_poc_edge_store.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_poc_meta.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_poc_pd.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_poc_tap_base.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/phy/mig_7series_v4_2_poc_top.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ui/mig_7series_v4_2_ui_cmd.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ui/mig_7series_v4_2_ui_rd_data.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ui/mig_7series_v4_2_ui_top.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/ui/mig_7series_v4_2_ui_wr_data.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/system_mig_7series_0_0_mig_sim.v" \
"../../../bd/system/ip/system_mig_7series_0_0/system_mig_7series_0_0/user_design/rtl/system_mig_7series_0_0.v" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/sim/bd_44e3.v" \

vlog -work xlconstant_v1_1_8  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/d390/hdl/xlconstant_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_0/sim/bd_44e3_one_0.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_1/sim/bd_44e3_psr0_0.vhd" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_2/sim/bd_44e3_psr_aclk_0.vhd" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_3/sim/bd_44e3_psr_aclk1_0.vhd" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/bd53/hdl/sc_switchboard_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_4/sim/bd_44e3_arsw_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_5/sim/bd_44e3_rsw_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_6/sim/bd_44e3_awsw_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_7/sim/bd_44e3_wsw_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_8/sim/bd_44e3_bsw_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c6b2/hdl/sc_mmu_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_9/sim/bd_44e3_s00mmu_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/abb8/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_10/sim/bd_44e3_s00tr_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/7827/hdl/sc_si_converter_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_11/sim/bd_44e3_s00sic_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/79ce/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_12/sim/bd_44e3_s00a2s_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/sc_node_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_13/sim/bd_44e3_sarn_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_14/sim/bd_44e3_srn_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_15/sim/bd_44e3_sawn_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_16/sim/bd_44e3_swn_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_17/sim/bd_44e3_sbn_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_18/sim/bd_44e3_s01mmu_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_19/sim/bd_44e3_s01tr_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_20/sim/bd_44e3_s01sic_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_21/sim/bd_44e3_s01a2s_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_22/sim/bd_44e3_sarn_1.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_23/sim/bd_44e3_srn_1.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ebf7/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_24/sim/bd_44e3_m00s2a_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_25/sim/bd_44e3_m00arn_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_26/sim/bd_44e3_m00rn_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_27/sim/bd_44e3_m00awn_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_28/sim/bd_44e3_m00wn_0.sv" \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_29/sim/bd_44e3_m00bn_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/6eea/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/bd_0/ip/ip_30/sim/bd_44e3_m00e_0.sv" \

vlog -work axi_vip_v1_1_15  -incr "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/5753/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/c2c6" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/ec67/hdl" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/f0b6/hdl/verilog" "+incdir+../../../../uBlaze_2.gen/sources_1/bd/system/ipshared/35de/hdl/verilog" "+incdir+C:/Programas/Vivadou/Vivado/2023.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_12 -l xil_defaultlib -l lmb_v10_v3_0_13 -l lmb_bram_if_cntlr_v4_0_23 -l blk_mem_gen_v8_4_7 -l axi_lite_ipif_v3_0_4 -l mdm_v3_2_25 -l lib_cdc_v1_0_2 -l proc_sys_reset_v5_0_14 -l interrupt_control_v3_1_5 -l axi_gpio_v2_0_31 -l generic_baseblocks_v2_1_1 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_29 -l fifo_generator_v13_2_9 -l axi_data_fifo_v2_1_28 -l axi_crossbar_v2_1_30 -l util_vector_logic_v2_0_3 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l axi_uartlite_v2_0_33 -l xlconstant_v1_1_8 -l smartconnect_v1_0 -l axi_vip_v1_1_15 \
"../../../bd/system/ip/system_axi_smc_0/sim/system_axi_smc_0.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/system/ip/system_rst_mig_7series_0_81M_0/sim/system_rst_mig_7series_0_81M_0.vhd" \
"../../../bd/system/ipshared/bd79/hdl/periph_sel_ip_v1_0_S00_AXI.vhd" \
"../../../bd/system/ipshared/bd79/hdl/periph_sel_ip_v1_0.vhd" \
"../../../bd/system/ip/system_periph_sel_ip_0_0/sim/system_periph_sel_ip_0_0.vhd" \
"../../../bd/system/sim/system.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

