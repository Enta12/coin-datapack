execute unless data storage coins:temp piter[0] run return 0
execute store result score #want coins.math run data get storage coins:temp piter[0].count
data modify storage coins:temp wrow set value {}
data modify storage coins:temp wrow.type set from storage coins:temp piter[0].type
data remove storage coins:temp piter[0]
function coins:bank/spread_round
function coins:admin/pay_loop
