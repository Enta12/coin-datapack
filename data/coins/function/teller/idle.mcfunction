# Once a second, tellers with a player within 8 blocks turn to face them.
execute as @e[type=minecraft:copper_golem,tag=coins.teller] at @s if entity @a[distance=..8] facing entity @p eyes run tp @s ~ ~ ~ ~ ~
execute if entity @e[type=minecraft:copper_golem,tag=coins.teller] run schedule function coins:teller/idle 20t
