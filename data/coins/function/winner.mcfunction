# /function coins:winner {portrait:"AnyName"}
$data modify storage coins:temp portrait set value "$(portrait)"
execute unless data storage coins:winners list run data modify storage coins:winners list set value []
data modify storage coins:temp pool set value []
data modify storage coins:temp pool set from storage coins:winners list
scoreboard players set #found coins.math 0
function coins:winner/scan
$execute if score #found coins.math matches 1 run tellraw @s [{"text":"[Coins] ","color":"gold","bold":true},{"text":"$(portrait)","color":"white"},{"text":" is already a winner.","color":"gray"}]
execute if score #found coins.math matches 1 run return fail
data modify storage coins:winners list append from storage coins:temp portrait
$tellraw @s [{"text":"[Coins] ","color":"gold","bold":true},{"text":"Added winner ","color":"white"},{"text":"$(portrait)","color":"#C4A4C4"},{"text":".","color":"white"}]
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.5 1
