# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct D:\veliog_project_num1_minceol\project_0701_logictest\actu2_wrapper\platform.tcl
# 
# OR launch xsct and run below command.
# source D:\veliog_project_num1_minceol\project_0701_logictest\actu2_wrapper\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {actu2_wrapper}\
-hw {D:\veliog_project_num1_minceol\project_0701_logictest\actu2_wrapper.xsa}\
-out {D:/veliog_project_num1_minceol/project_0701_logictest}

platform write
domain create -name {standalone_microblaze_0} -display-name {standalone_microblaze_0} -os {standalone} -proc {microblaze_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {actu2_wrapper}
platform generate -quick
platform generate
platform clean
platform generate
