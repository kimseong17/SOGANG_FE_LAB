#!bin/csh -f
# edit

#module load syn/2021.06-SP5-5
module load tx/2021.06-SP5-5

setenv work_path /DATA/home/edu010/DFT/evaluation/4_ATPG #setenv tool_path /global/apps/syn_2021.06-SP5-5
setenv tool_path "/tools/synopsys/testmax/V-2023.12-SP5 /tools/synopsys/syn/V-2023.12-SP5-5"


set path = (. $tool_path/bin $path)

alias g 'gvim'
