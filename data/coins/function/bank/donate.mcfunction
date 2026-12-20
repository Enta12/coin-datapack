# Gives #n coins of the kind in coins:temp ctx to the server: they leave the player and stay in the vault, so the free stock grows.
scoreboard players set #tot coins.math 0
function coins:bank/donate_quiet
execute if score #tot coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You have none of these coins.","color":"red"}]
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Thank you! You gave ","color":"white"},{"score":{"name":"#tot","objective":"coins.math"},"color":"gold"},{"text":" coin(s) to the server.","color":"white"}]
