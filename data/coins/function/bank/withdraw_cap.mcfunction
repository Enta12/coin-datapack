# macro type. #want = #n, limited to the account balance of that coin type.
$scoreboard players add @s coins.a.$(type) 0
$scoreboard players operation #bal coins.math = @s coins.a.$(type)
scoreboard players operation #want coins.math = #n coins.math
execute if score #want coins.math > #bal coins.math run scoreboard players operation #want coins.math = #bal coins.math
