# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct D:\Vivado\vi06292\actu2_wrapper\platform.tcl
# 
# OR launch xsct and run below command.
# source D:\Vivado\vi06292\actu2_wrapper\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {actu2_wrapper}\
-hw {D:\Vivado\vi06292\actu2_wrapper.xsa}\
-out {D:/Vivado/vi06292}

platform write
domain create -name {standalone_microblaze_0} -display-name {standalone_microblaze_0} -os {standalone} -proc {microblaze_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {actu2_wrapper}
platform generate -quick
bsp reload
bsp reload
platform generate
platform clean
platform generate
platform active {actu2_wrapper}
bsp reload
bsp reload
bsp reload
bsp reload
platform active {actu2_wrapper}
platform generate
platform config -updatehw {D:/_veilog/basys_rainsensor_test/basys_rainsensor_test/actu2_wrapper.xsa}
platform config -updatehw {D:/_veilog/basys_rainsensor_test/basys_rainsensor_test/actu2_wrapper.xsa}
platform generate -domains 
platform generate -domains standalone_microblaze_0 
platform active {actu2_wrapper}
platform config -updatehw {D:/veliog_project_num1_minceol/basys_rainsensor_test_0630/actu2_wrapper.xsa}
platform generate -domains 
platform config -updatehw {D:/veliog_project_num1_minceol/basys_rainsensor_test_0630/actu2_wrapper.xsa}
platform config -updatehw {D:/veliog_project_num1_minceol/basys_rainsensor_test_0630/actu2_wrapper.xsa}
platform config -updatehw {D:/veliog_project_num1_minceol/basys_rainsensor_test_0630/actu2_wrapper.xsa}
platform clean
platform generate
platform clean
platform generate
