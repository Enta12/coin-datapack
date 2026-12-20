$data modify storage coins:temp ui.p set value ',{label:{text:"$(portrait) $(type) give 1"},width:150,action:{type:"minecraft:run_command",command:"trigger coins.act set $(d1)"}},{label:{text:"give 10"},width:70,action:{type:"minecraft:run_command",command:"trigger coins.act set $(d10)"}}'
function coins:ui/append
