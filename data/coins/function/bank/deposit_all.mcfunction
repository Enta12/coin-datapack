# Puts every bank coin in the player's inventory into their account.
scoreboard players set #tot coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
function coins:bank/deposit_loop
execute if score #tot coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You have no coins in your inventory.","color":"red"}]
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Deposited ","color":"white"},{"score":{"name":"#tot","objective":"coins.math"},"color":"gold"},{"text":" coin(s) into your account.","color":"white"}]
