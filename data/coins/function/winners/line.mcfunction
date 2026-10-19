execute unless data storage coins:temp pool[0] run return 0
data modify storage coins:temp name set from storage coins:temp pool[0]
function coins:winners/print with storage coins:temp
data remove storage coins:temp pool[0]
function coins:winners/line
