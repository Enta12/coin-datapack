# macro key. Takes up to #want coins of this kind from the player's account and gives them.
$scoreboard players add @s coins.b.$(key) 0
$scoreboard players operation #bal coins.math = @s coins.b.$(key)
scoreboard players operation #t coins.math = #want coins.math
execute if score #t coins.math > #bal coins.math run scoreboard players operation #t coins.math = #bal coins.math
execute if score #t coins.math matches ..0 run return 0
scoreboard players operation #want coins.math -= #t coins.math
scoreboard players operation #tot coins.math += #t coins.math
$scoreboard players operation @s coins.b.$(key) -= #t coins.math
data modify storage coins:temp ctx set value {}
$data modify storage coins:temp ctx.key set value "$(key)"
function coins:bank/resolve2 with storage coins:temp ctx
scoreboard players operation #d coins.math = #t coins.math
scoreboard players operation #d coins.math *= #-1 coins.math
function coins:bank/add_vault with storage coins:temp ctx
function coins:bank/add_deposits with storage coins:temp ctx
execute store result storage coins:temp ctx.count int 1 run scoreboard players get #t coins.math
function coins:give with storage coins:temp ctx
