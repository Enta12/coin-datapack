# Exchange step 2: the clicked kind is the one the player takes. Gives all coins of the chosen kind it can, at equal value.
execute if score @s coins.sel matches 0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Choose the coin to give first.","color":"red"}]
data modify storage coins:temp take set from storage coins:temp ctx
scoreboard players operation #gi coins.math = @s coins.sel
scoreboard players remove #gi coins.math 1
data modify storage coins:temp ctx set value {}
execute store result storage coins:temp act2.idx int 1 run scoreboard players get #gi coins.math
function coins:bank/resolve with storage coins:temp act2
data modify storage coins:temp exg set from storage coins:temp ctx
data modify storage coins:temp ctx set from storage coins:temp take
execute if score #idx coins.math = #gi coins.math run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Choose a different coin.","color":"red"}]
execute store result score #vg coins.math run data get storage coins:temp exg.value
execute store result score #vt coins.math run data get storage coins:temp ctx.value
data modify storage coins:temp tf set value {}
data modify storage coins:temp tf.type set from storage coins:temp ctx.grp
function coins:bank/type_free with storage coins:temp tf
execute store result score #kv coins.math run data get storage coins:temp ctx.vault
execute if score #free coins.math > #kv coins.math run scoreboard players operation #free coins.math = #kv coins.math
function coins:bank/count_give with storage coins:temp exg
scoreboard players set #give coins.math 0
scoreboard players set #take coins.math 0
execute if score #vg coins.math = #vt coins.math run function coins:bank/ex_eq
execute if score #vg coins.math > #vt coins.math run function coins:bank/ex_down
execute if score #vg coins.math < #vt coins.math run function coins:bank/ex_up
execute if score #give coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Not enough coins to give, or the bank has no stock of that coin.","color":"red"}]
execute if score #take coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Not enough coins to give, or the bank has no stock of that coin.","color":"red"}]
execute store result storage coins:temp exg.count int 1 run scoreboard players get #give coins.math
function coins:bank/clear_n with storage coins:temp exg
scoreboard players operation #d coins.math = #give coins.math
function coins:bank/add_vault with storage coins:temp exg
scoreboard players operation #d coins.math = #take coins.math
scoreboard players operation #d coins.math *= #-1 coins.math
function coins:bank/add_vault with storage coins:temp ctx
execute store result storage coins:temp ctx.count int 1 run scoreboard players get #take coins.math
function coins:give with storage coins:temp ctx
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Exchanged ","color":"white"},{"score":{"name":"#give","objective":"coins.math"},"color":"gold"},{"text":" for ","color":"white"},{"score":{"name":"#take","objective":"coins.math"},"color":"gold"},{"text":".","color":"white"}]
scoreboard players set @s coins.sel 0
