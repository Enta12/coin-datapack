$data modify storage coins:temp ui.p set value ',{label:{text:"Give $(portrait) $(type)"},width:240,action:{type:"minecraft:run_command",command:"trigger coins.act set $(sel)"}}'
function coins:ui/append
