# macro key. #n coins asked, limited to the account balance.
$scoreboard players add @s coins.b.$(key) 0
$scoreboard players operation #bal coins.math = @s coins.b.$(key)
execute if score #n coins.math > #bal coins.math run scoreboard players operation #n coins.math = #bal coins.math
execute if score #n coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Nothing to withdraw.","color":"red"}]
$scoreboard players operation @s coins.b.$(key) -= #n coins.math
scoreboard players operation #d coins.math = #n coins.math
scoreboard players operation #d coins.math *= #-1 coins.math
function coins:bank/add_vault with storage coins:temp ctx
function coins:bank/add_deposits with storage coins:temp ctx
execute store result storage coins:temp ctx.count int 1 run scoreboard players get #n coins.math
function coins:give with storage coins:temp ctx
