# Once a second, tellers with a player within 8 blocks turn to face them.
execute as @e[type=minecraft:copper_golem,tag=coins.teller] at @s if entity @a[distance=..8] facing entity @p eyes run tp @s ~ ~ ~ ~ ~
# Always reschedule: if the loop only continued while a teller was loaded, it died for good the first time every teller's chunk was unloaded.
schedule function coins:teller/idle 20t
