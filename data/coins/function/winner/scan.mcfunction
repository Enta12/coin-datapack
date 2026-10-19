execute unless data storage coins:temp pool[0] run return 0
execute store result score #diff coins.math run data modify storage coins:temp pool[0] set from storage coins:temp portrait
execute if score #diff coins.math matches 0 run scoreboard players set #found coins.math 1
execute if score #diff coins.math matches 0 run return 0
data remove storage coins:temp pool[0]
function coins:winner/scan
