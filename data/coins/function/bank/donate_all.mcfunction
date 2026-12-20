# Gives every bank coin in the player's inventory to the server.
scoreboard players set #tot coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
function coins:bank/donate_all_loop
execute if score #tot coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You have no coins to give.","color":"red"}]
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Thank you! You gave ","color":"white"},{"score":{"name":"#tot","objective":"coins.math"},"color":"gold"},{"text":" coin(s) to the server.","color":"white"}]
