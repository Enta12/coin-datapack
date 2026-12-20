# macro key, portrait, type, grp. Moves every coin of this kind from the inventory to the vault, and credits the account of that coin type.
$execute store result score #n coins.math run clear @s *[minecraft:custom_data={coins:1b,type:"$(type)",portrait:"$(portrait)"}]
execute if score #n coins.math matches ..0 run return 0
$scoreboard players operation @s coins.a.$(grp) += #n coins.math
scoreboard players operation #d coins.math = #n coins.math
function coins:bank/add_vault with storage coins:temp ctx
function coins:bank/add_tdep with storage coins:temp ctx
scoreboard players operation #tot coins.math += #n coins.math
