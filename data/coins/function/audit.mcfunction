# /function coins:audit  -- supply check for every coin kind and coin type
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Supply check (supply = vault + outside the bank)","color":"white"}]
data modify storage coins:temp iter set from storage coins:bank order
execute unless data storage coins:temp iter[0] run return run tellraw @s {"text":" No coin issued yet.","color":"gray"}
scoreboard players set #vv coins.math 0
function coins:audit_loop
tellraw @s [{"text":" Vault value in total: ","color":"white"},{"score":{"name":"#vv","objective":"coins.math"},"color":"gold"},{"text":" copper. Player balances are promises in copper value (scoreboard coins.bal), the Copper Panel shows them against the vault.","color":"gray"}]
