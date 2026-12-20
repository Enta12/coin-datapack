# Exchange step 1: remember the coin kind the player gives.
scoreboard players operation @s coins.sel = #idx coins.math
scoreboard players add @s coins.sel 1
