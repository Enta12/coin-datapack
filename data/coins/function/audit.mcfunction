# /function coins:audit  -- supply check for every coin kind
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Supply check (supply = vault + outside the bank; accounts are part of the vault)","color":"white"}]
data modify storage coins:temp iter set from storage coins:bank order
execute unless data storage coins:temp iter[0] run return run tellraw @s {"text":" No coin issued yet.","color":"gray"}
function coins:audit_loop
