$scoreboard players add @s coins.b.$(key) 0
$scoreboard players operation #b coins.math = @s coins.b.$(key)
$execute store result score #v coins.math run data get storage coins:bank kinds.$(key).value
scoreboard players operation #b coins.math *= #v coins.math
scoreboard players operation #bal coins.math += #b coins.math
