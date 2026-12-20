# Operations on one coin kind (index in #idx): 4 and 9 give #n to the server, 5 choose the coin to give, 6 choose the coin to take.
data modify storage coins:temp ctx set value {}
execute store result storage coins:temp act.idx int 1 run scoreboard players get #idx coins.math
function coins:bank/resolve with storage coins:temp act
execute unless data storage coins:temp ctx.portrait run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Unknown coin.","color":"red"}]
execute if score #op coins.math matches 4 run function coins:bank/donate
execute if score #op coins.math matches 9 run function coins:bank/donate
execute if score #op coins.math matches 5 run function coins:bank/select
execute if score #op coins.math matches 6 run function coins:bank/take
