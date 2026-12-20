$data modify storage coins:temp ui.p set value ',{label:{text:"$(portrait) $(type) -1 ($(bal))"},width:150,action:{type:"minecraft:run_command",command:"trigger coins.act set $(w1)"}},{label:{text:"-10"},width:60,action:{type:"minecraft:run_command",command:"trigger coins.act set $(w10)"}}'
function coins:ui/append
