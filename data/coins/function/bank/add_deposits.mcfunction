# macro key. Adds #d (can be negative) to the total held in accounts for that kind.
$execute store result score #x coins.math run data get storage coins:bank kinds.$(key).deposits
scoreboard players operation #x coins.math += #d coins.math
$execute store result storage coins:bank kinds.$(key).deposits int 1 run scoreboard players get #x coins.math
