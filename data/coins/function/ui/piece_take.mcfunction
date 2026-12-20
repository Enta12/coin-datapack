$data modify storage coins:temp ui.p set value ',{label:{text:"Take $(portrait) $(type)"},width:240,action:{type:"minecraft:run_command",command:"trigger coins.act set $(take)"}}'
function coins:ui/append
