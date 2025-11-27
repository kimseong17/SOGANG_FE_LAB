#!bin/csh -f
# edit

#module load syn/2018.06-SP4
module load syn/2021.06-SP5-5

setenv work_path  /DATA/home/edu010/DFT/evaluation/3_DFT
setenv tool_path /tools/synopsys/syn/V-2023.12-SP5-5
#setenv tool_path /global/apps/syn_2018.06-SP4

set path = (. $tool_path/bin $path)

alias g 'gvim'
