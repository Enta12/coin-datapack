# /function coins:draw {count:3}
$scoreboard players set #left coins.math $(count)
execute if score #left coins.math matches ..0 run tellraw @s [{"text":"[Coins] Count must be at least 1.","color":"red"}]
execute if score #left coins.math matches ..0 run return fail
execute unless data storage coins:winners list[0] run tellraw @s [{"text":"[Coins] No winners yet. ","color":"red"},{"text":"/function coins:winner {portrait:\"Name\"}","color":"white"}]
execute unless data storage coins:winners list[0] run return fail
function coins:draw/refill
execute unless data storage coins:temp pool[0] run tellraw @s [{"text":"[Coins] Every winner has weight 0.","color":"red"}]
execute unless data storage coins:temp pool[0] run return fail
function coins:draw/next
