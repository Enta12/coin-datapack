$execute store result score #pv coins.math run data get storage coins:bank kinds.$(key).vault
$execute store result score #pd coins.math run data get storage coins:bank kinds.$(key).deposits
scoreboard players operation #pv coins.math -= #pd coins.math
scoreboard players operation #free coins.math += #pv coins.math
