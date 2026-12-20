# macro key, portrait, type. Moves every coin of this kind from the inventory to the vault and adds its value to the player's balance (copper value).
$execute store result score #n coins.math run clear @s *[minecraft:custom_data={coins:1b,type:"$(type)",portrait:"$(portrait)"}]
execute if score #n coins.math matches ..0 run return 0
execute store result score #kv coins.math run data get storage coins:temp ctx.value
scoreboard players operation #cv coins.math = #n coins.math
scoreboard players operation #cv coins.math *= #kv coins.math
scoreboard players add @s coins.bal 0
scoreboard players operation @s coins.bal += #cv coins.math
scoreboard players operation #d coins.math = #n coins.math
function coins:bank/add_vault with storage coins:temp ctx
scoreboard players operation #tot coins.math += #n coins.math
