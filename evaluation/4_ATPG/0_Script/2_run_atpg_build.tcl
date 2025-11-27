## B12 : Ignore floating input error
set_rules B12 ignore

##set the parameters that control the learning process
set_learning -atpg_equivalence

##run build model
run_build_model ${DESIGN_NAME}
