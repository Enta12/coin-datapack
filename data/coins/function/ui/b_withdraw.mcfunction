data modify storage coins:temp ui.p set value ',{label:{text:"Withdraw coins"},width:240,tooltip:{text:"Take diamond, gold, iron or copper coins out of your account."},action:{type:"minecraft:run_command",command:"trigger coins.act set 11002"}}'
function coins:ui/append
