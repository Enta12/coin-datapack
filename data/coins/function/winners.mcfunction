execute unless data storage coins:winners list[0] run tellraw @s [{"text":"[Coins] ","color":"gold","bold":true},{"text":"No winners yet.","color":"white"}]
execute unless data storage coins:winners list[0] run return 0
tellraw @s [{"text":"[Coins] ","color":"gold","bold":true},{"text":"Winners","color":"white"}]
data modify storage coins:temp pool set from storage coins:winners list
function coins:winners/line
