execute unless data storage coins:temp src[0] run return 0
data modify storage coins:temp portrait set from storage coins:temp src[0]
data remove storage coins:temp src[0]
function coins:draw/copies with storage coins:temp
function coins:draw/expand
