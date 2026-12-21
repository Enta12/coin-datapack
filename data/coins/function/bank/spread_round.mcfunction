# Takes #want coins of the coin type in coins:temp wrow.type from the vault and gives them to the player, mixing the portraits: the kinds in stock are visited in a random order, each gives an equal share, and the rounds repeat until the amount is paid or the stock is empty. Adds the number paid to #tot.
execute if score #want coins.math matches ..0 run return 0
data modify storage coins:temp iter set from storage coins:bank order
execute store result score #sn coins.math run data get storage coins:temp iter
execute if score #sn coins.math matches ..0 run return 0
execute store result score #sr coins.math run random value 0..1000000
scoreboard players operation #sr coins.math %= #sn coins.math
function coins:bank/spread_rot
data modify storage coins:temp citer set from storage coins:temp iter
scoreboard players set #k coins.math 0
function coins:bank/spread_cloop
execute if score #k coins.math matches ..0 run return 0
scoreboard players operation #share coins.math = #want coins.math
scoreboard players operation #share coins.math += #k coins.math
scoreboard players remove #share coins.math 1
scoreboard players operation #share coins.math /= #k coins.math
scoreboard players operation #before coins.math = #want coins.math
function coins:bank/spread_loop
execute if score #want coins.math matches 1.. unless score #want coins.math = #before coins.math run function coins:bank/spread_round
