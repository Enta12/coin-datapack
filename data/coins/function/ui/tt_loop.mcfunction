execute unless data storage coins:temp iter[0] run return 0
data modify storage coins:temp wrow.key set from storage coins:temp iter[0]
data remove storage coins:temp iter[0]
function coins:ui/tt_line with storage coins:temp wrow
function coins:ui/tt_loop
