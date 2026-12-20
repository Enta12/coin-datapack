$data modify storage coins:temp ui.p set value ',{label:{text:"Deposit $(portrait) $(type) (account: $(bal))"},width:240,action:{type:"minecraft:run_command",command:"trigger coins.act set $(dep)"}}'
function coins:ui/append
