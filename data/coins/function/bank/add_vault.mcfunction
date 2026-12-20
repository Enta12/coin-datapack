# macro key. Adds #d (can be negative) to the vault of that kind.
$execute store result score #x coins.math run data get storage coins:bank kinds.$(key).vault
scoreboard players operation #x coins.math += #d coins.math
$execute store result storage coins:bank kinds.$(key).vault int 1 run scoreboard players get #x coins.math
