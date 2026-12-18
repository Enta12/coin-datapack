# Already a winner: one more win means one more share of the draw.
scoreboard players set #w coins.math 1
$execute if data storage coins:weights "$(portrait)" store result score #w coins.math run data get storage coins:weights "$(portrait)"
scoreboard players add #w coins.math 1
$execute store result storage coins:weights "$(portrait)" int 1 run scoreboard players get #w coins.math
$tellraw @s [{"text":"[Coins] ","color":"gold","bold":true},{"text":"$(portrait)","color":"white"},{"text":" has won again: weight ","color":"gray"},{"score":{"name":"#w","objective":"coins.math"},"color":"white"},{"text":".","color":"gray"}]
