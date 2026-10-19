execute if score #left coins.math matches ..0 run return 0
execute unless data storage coins:temp pool[0] run data modify storage coins:temp pool set from storage coins:winners list
execute store result score #max coins.math run data get storage coins:temp pool
scoreboard players remove #max coins.math 1
execute store result storage coins:temp max int 1 run scoreboard players get #max coins.math
function coins:draw/roll with storage coins:temp
scoreboard players remove #left coins.math 1
function coins:draw/next
