# Runs as the player who used /trigger coins.act. Code = action * 1000 + index.
# 2 take 1 of a coin type, 3 take 10 (index = type), 4 give 1 to the server, 9 give 10, 5 choose coin to give, 6 choose coin to take (index = coin kind)
# 7 claim bonus, 8 admin buttons, 10 give all coins to the server, 11 go to a screen (index = 0 main, 2 withdraw, 3 exchange, 4 donate, 7 admin)
# 12 put all inventory coins in the account, 13 welcome gift, 14 close the window
scoreboard players operation #code coins.math = @s coins.act
scoreboard players set @s coins.act 0
scoreboard players enable @s coins.act
execute at @s unless entity @e[tag=coins.teller,distance=..8] run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Stand next to a teller.","color":"red"}]
scoreboard players set #poll coins.math 300
scoreboard players operation #op coins.math = #code coins.math
scoreboard players operation #op coins.math /= #1000 coins.math
scoreboard players operation #idx coins.math = #code coins.math
scoreboard players operation #idx coins.math %= #1000 coins.math
# 14 close the window
execute if score #op coins.math matches 14 run return run dialog clear @s
# Giving coins to the server is an admin feature.
execute unless entity @s[tag=coins.admin] if score #op coins.math matches 4 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Only admins can use this.","color":"red"}]
execute unless entity @s[tag=coins.admin] if score #op coins.math matches 9..10 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Only admins can use this.","color":"red"}]
execute unless entity @s[tag=coins.admin] if score #op coins.math matches 11 if score #idx coins.math matches 4 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Only admins can use this.","color":"red"}]
execute if score #op coins.math matches 8 run return run function coins:admin/act
execute if score #op coins.math matches 11 run return run function coins:ui/go
execute if score #op coins.math matches 7 run function coins:bonus/claim
execute if score #op coins.math matches 10 run function coins:bank/donate_all
execute if score #op coins.math matches 12 run function coins:bank/deposit_all
execute if score #op coins.math matches 13 run function coins:bank/gift_claim
execute if score #op coins.math matches 2 run scoreboard players set #n coins.math 1
execute if score #op coins.math matches 3 run scoreboard players set #n coins.math 10
execute if score #op coins.math matches 15 run scoreboard players set #n coins.math 1000000
execute if score #op coins.math matches 2..3 run function coins:bank/withdraw_idx
execute if score #op coins.math matches 15 run function coins:bank/withdraw_idx
execute if score #op coins.math matches 4 run scoreboard players set #n coins.math 1
execute if score #op coins.math matches 9 run scoreboard players set #n coins.math 10
execute if score #op coins.math matches 4 run function coins:bank/kind_op
execute if score #op coins.math matches 9 run function coins:bank/kind_op
function coins:ui/open
