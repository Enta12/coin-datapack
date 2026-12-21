# Moves the first #sr kinds of the list to its end (random starting point).
execute if score #sr coins.math matches ..0 run return 0
data modify storage coins:temp iter append from storage coins:temp iter[0]
data remove storage coins:temp iter[0]
scoreboard players remove #sr coins.math 1
function coins:bank/spread_rot
