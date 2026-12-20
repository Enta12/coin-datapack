execute unless data storage coins:temp iter[0] run return 0
data modify storage coins:temp pickrow set value {}
data modify storage coins:temp pickrow.key set from storage coins:temp iter[0]
data modify storage coins:temp pickrow.type set from storage coins:temp pick.type
data remove storage coins:temp iter[0]
function coins:bank/pick_line with storage coins:temp pickrow
function coins:bank/pick_loop
