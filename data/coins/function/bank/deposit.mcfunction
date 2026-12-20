# macro key, portrait, type. All coins of that kind in the player's inventory go to the vault and the account.
$execute store result score #n coins.math run clear @s *[minecraft:custom_data={coins:1b,type:"$(type)",portrait:"$(portrait)"}]
execute if score #n coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You have none of these coins.","color":"red"}]
$scoreboard players operation @s coins.b.$(key) += #n coins.math
scoreboard players operation #d coins.math = #n coins.math
function coins:bank/add_vault with storage coins:temp ctx
function coins:bank/add_deposits with storage coins:temp ctx
