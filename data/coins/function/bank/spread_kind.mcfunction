# macro key. Takes up to #share coins (and no more than #want or the stock) from the vault of this kind and gives them to the player.
$execute store result score #pv coins.math run data get storage coins:bank kinds.$(key).vault
scoreboard players operation #t coins.math = #share coins.math
execute if score #t coins.math > #want coins.math run scoreboard players operation #t coins.math = #want coins.math
execute if score #t coins.math > #pv coins.math run scoreboard players operation #t coins.math = #pv coins.math
execute if score #t coins.math matches ..0 run return 0
scoreboard players operation #want coins.math -= #t coins.math
scoreboard players operation #tot coins.math += #t coins.math
data modify storage coins:temp ctx set value {}
$data modify storage coins:temp ctx.key set value "$(key)"
function coins:bank/resolve2 with storage coins:temp ctx
scoreboard players operation #d coins.math = #t coins.math
scoreboard players operation #d coins.math *= #-1 coins.math
function coins:bank/add_vault with storage coins:temp ctx
execute store result storage coins:temp ctx.count int 1 run scoreboard players get #t coins.math
function coins:give with storage coins:temp ctx
