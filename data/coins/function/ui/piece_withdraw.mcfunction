$data modify storage coins:temp ui.p set value ',{label:{text:"$(label): $(bal)  take 1"},width:200,action:{type:"minecraft:run_command",command:"trigger coins.act set $(w1)"}},{label:{text:"take 10"},width:70,action:{type:"minecraft:run_command",command:"trigger coins.act set $(w10)"}}'
function coins:ui/append
