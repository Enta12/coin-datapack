execute unless data storage coins:temp iter[0] run return 0
execute if score #want coins.math matches ..0 run return 0
data modify storage coins:temp srow set value {}
data modify storage coins:temp srow.key set from storage coins:temp iter[0]
data modify storage coins:temp srow.type set from storage coins:temp wrow.type
data remove storage coins:temp iter[0]
function coins:bank/spread_line with storage coins:temp srow
function coins:bank/spread_loop
