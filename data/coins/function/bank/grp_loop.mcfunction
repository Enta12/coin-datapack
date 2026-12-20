execute unless data storage coins:temp giter[0] run return 0
data modify storage coins:temp grow set value {}
data modify storage coins:temp grow.key set from storage coins:temp giter[0]
data remove storage coins:temp giter[0]
function coins:bank/grp_line with storage coins:temp grow
function coins:bank/grp_loop
