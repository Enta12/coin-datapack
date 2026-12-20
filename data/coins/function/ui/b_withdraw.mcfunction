data modify storage coins:temp ui.p set value ',{label:{text:"Withdraw coins"},width:240,tooltip:{text:"Your balance is one amount. Take any coin type out of it, as long as the vault has the coins."},action:{type:"minecraft:run_command",command:"trigger coins.act set 11002"}}'
function coins:ui/append
