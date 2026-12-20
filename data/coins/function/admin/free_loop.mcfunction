execute unless data storage coins:temp iter[0] run return 0
data modify storage coins:temp frow.key set from storage coins:temp iter[0]
data remove storage coins:temp iter[0]
function coins:admin/free_line with storage coins:temp frow
function coins:admin/free_loop
