# Runs as the player who used /trigger coins.act. Code = action * 1000 + coin index.
# 8 admin amount buttons
# 10 give all coins to the server
# 1 deposit all, 2 withdraw 1, 3 withdraw 10, 4 give 1 to the server, 9 give 10 to the server, 5 choose coin to give, 6 choose coin to take (exchange), 7 claim bonus
scoreboard players operation #code coins.math = @s coins.act
scoreboard players set @s coins.act 0
scoreboard players enable @s coins.act
execute at @s unless entity @e[tag=coins.teller,distance=..8] run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Stand next to a teller.","color":"red"}]
scoreboard players set #poll coins.math 300
scoreboard players operation #op coins.math = #code coins.math
scoreboard players operation #op coins.math /= #1000 coins.math
scoreboard players operation #idx coins.math = #code coins.math
scoreboard players operation #idx coins.math %= #1000 coins.math
execute if score #op coins.math matches 7 run return run function coins:bonus/claim
execute if score #op coins.math matches 11 run return run function coins:ui/back
execute if score #op coins.math matches 10 run function coins:bank/donate_all
execute if score #op coins.math matches 10 run return run function coins:bank/show
execute if score #op coins.math matches 8 run return run function coins:admin/act
data modify storage coins:temp ctx set value {}
execute store result storage coins:temp act.idx int 1 run scoreboard players get #idx coins.math
function coins:bank/resolve with storage coins:temp act
execute unless data storage coins:temp ctx.portrait run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Unknown coin.","color":"red"}]
execute if score #op coins.math matches 1 run function coins:bank/deposit with storage coins:temp ctx
execute if score #op coins.math matches 2 run function coins:bank/withdraw_1 with storage coins:temp ctx
execute if score #op coins.math matches 3 run function coins:bank/withdraw_10 with storage coins:temp ctx
execute if score #op coins.math matches 4 run function coins:bank/donate_1 with storage coins:temp ctx
execute if score #op coins.math matches 9 run function coins:bank/donate_10 with storage coins:temp ctx
execute if score #op coins.math matches 5 run function coins:bank/select
execute if score #op coins.math matches 6 run function coins:bank/take
function coins:bank/show
