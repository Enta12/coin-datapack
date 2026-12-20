execute unless data storage coins:temp titer[0] run return 0
data modify storage coins:temp row set value {}
data modify storage coins:temp row.type set from storage coins:temp titer[0].type
data remove storage coins:temp titer[0]
function coins:bonus/total_line with storage coins:temp row
function coins:bonus/total_loop
