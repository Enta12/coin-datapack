# macro idx: put the coin kind at that position of coins:bank order into coins:temp ctx
$data modify storage coins:temp ctx.key set from storage coins:bank order[$(idx)]
function coins:bank/resolve2 with storage coins:temp ctx
