$scoreboard players add @s coins.a.$(type) 0
$scoreboard players operation #b coins.math = @s coins.a.$(type)
$execute store result score #v coins.math run data get storage coins:bank config.values.$(type)
scoreboard players operation #b coins.math *= #v coins.math
scoreboard players operation #bal coins.math += #b coins.math
