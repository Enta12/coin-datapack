execute unless data storage coins:temp iter[0] run return 0
execute if score #want coins.math matches ..0 run return 0
data modify storage coins:temp frow.key set from storage coins:temp iter[0]
data remove storage coins:temp iter[0]
function coins:admin/take_line with storage coins:temp frow
function coins:admin/take_loop
