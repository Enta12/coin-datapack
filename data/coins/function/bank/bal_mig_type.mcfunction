# macro type.
$execute store result score #v coins.math run data get storage coins:bank config.values.$(type)
$scoreboard players operation * coins.tmp = * coins.a.$(type)
scoreboard players operation * coins.tmp *= #v coins.math
scoreboard players operation * coins.bal += * coins.tmp
scoreboard players reset * coins.tmp
