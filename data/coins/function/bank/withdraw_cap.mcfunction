# macro type. #wv = value of one coin of the type, #want = #n limited to what the balance can pay.
$execute store result score #wv coins.math run data get storage coins:bank config.values.$(type)
scoreboard players add @s coins.bal 0
scoreboard players operation #bal coins.math = @s coins.bal
scoreboard players operation #bal coins.math /= #wv coins.math
scoreboard players operation #want coins.math = #n coins.math
execute if score #want coins.math > #bal coins.math run scoreboard players operation #want coins.math = #bal coins.math
