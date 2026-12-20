execute unless data storage coins:temp piter[0] run return 0
execute store result score #want coins.math run data get storage coins:temp piter[0].count
data modify storage coins:temp iter set from storage coins:bank order
data modify storage coins:temp frow set value {}
data modify storage coins:temp frow.type set from storage coins:temp piter[0].type
data remove storage coins:temp piter[0]
function coins:admin/take_loop
function coins:admin/pay_loop
