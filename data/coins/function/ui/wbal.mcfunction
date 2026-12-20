$scoreboard players add @s coins.a.$(type) 0
$execute store result storage coins:temp wrow.bal int 1 run scoreboard players get @s coins.a.$(type)
