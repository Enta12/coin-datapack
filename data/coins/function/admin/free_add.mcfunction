$execute store result score #pv coins.math run data get storage coins:bank kinds.$(key).vault
scoreboard players operation #free coins.math += #pv coins.math
