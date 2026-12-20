# macro type. Adds #d (can be negative) to the total held in accounts of that coin type.
$execute store result score #x coins.math run data get storage coins:bank types.$(type).deposits
scoreboard players operation #x coins.math += #d coins.math
$execute store result storage coins:bank types.$(type).deposits int 1 run scoreboard players get #x coins.math
