execute unless data storage coins:temp iter[0] run return 0
data modify storage coins:temp row set value {}
data modify storage coins:temp row.key set from storage coins:temp iter[0]
data remove storage coins:temp iter[0]
function coins:bank/donate_all_line with storage coins:temp row
function coins:bank/donate_all_loop
