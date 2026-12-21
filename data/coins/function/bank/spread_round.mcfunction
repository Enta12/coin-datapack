# Takes #want coins of the coin type in coins:temp wrow.type from the vault and gives them to the player. The portraits are mixed by luck, weighted by stock: a portrait with 100 coins in the vault is chosen about ten times more often than one with 10. Each round gives every kind in stock about (coins wanted x its stock / total stock), rounded up or down by chance; rounds repeat until the amount is paid. Adds the number paid to #tot.
execute if score #want coins.math matches ..0 run return 0
scoreboard players set #mode coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
data modify storage coins:temp citer set from storage coins:bank order
scoreboard players set #total coins.math 0
function coins:bank/spread_cloop
execute if score #total coins.math matches ..0 run return 0
# a round cannot pay more than the vault holds
scoreboard players operation #bw coins.math = #want coins.math
execute if score #bw coins.math > #total coins.math run scoreboard players operation #bw coins.math = #total coins.math
scoreboard players operation #before coins.math = #want coins.math
function coins:bank/spread_loop
# no progress by chance: pay what is left in order, so an exact amount is always paid
execute if score #want coins.math matches 1.. if score #want coins.math = #before coins.math run function coins:bank/spread_sweep
execute if score #want coins.math matches 1.. unless score #want coins.math = #before coins.math run function coins:bank/spread_round
