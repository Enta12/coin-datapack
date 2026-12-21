# Counts the kinds of the type that still have stock (#k).
execute unless data storage coins:temp citer[0] run return 0
data modify storage coins:temp crow set value {}
data modify storage coins:temp crow.key set from storage coins:temp citer[0]
data modify storage coins:temp crow.type set from storage coins:temp wrow.type
data remove storage coins:temp citer[0]
function coins:bank/spread_cline with storage coins:temp crow
function coins:bank/spread_cloop
