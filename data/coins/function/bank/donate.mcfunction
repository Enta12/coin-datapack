# Gives #n coins of the kind in coins:temp ctx to the server: they leave the player and stay in the vault, so the free stock grows.
function coins:bank/count_give with storage coins:temp ctx
execute if score #n coins.math > #have coins.math run scoreboard players operation #n coins.math = #have coins.math
execute if score #n coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You have none of these coins.","color":"red"}]
execute store result storage coins:temp ctx.count int 1 run scoreboard players get #n coins.math
function coins:bank/clear_n with storage coins:temp ctx
scoreboard players operation #d coins.math = #n coins.math
function coins:bank/add_vault with storage coins:temp ctx
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Thank you! You gave ","color":"white"},{"score":{"name":"#n","objective":"coins.math"},"color":"gold"},{"text":" coin(s) to the server.","color":"white"}]
