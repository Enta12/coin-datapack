data modify storage coins:temp ui.p set value ',{label:{text:"Give coins to the server"},width:240,tooltip:{text:"The coins stay in the vault and help pay for server projects."},action:{type:"minecraft:run_command",command:"trigger coins.act set 11004"}}'
function coins:ui/append
