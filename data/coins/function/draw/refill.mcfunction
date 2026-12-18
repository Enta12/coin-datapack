# Rebuilds the draw pool: every winner appears once per win (their weight, 1 when unset).
data modify storage coins:temp pool set value []
data modify storage coins:temp src set from storage coins:winners list
function coins:draw/expand
