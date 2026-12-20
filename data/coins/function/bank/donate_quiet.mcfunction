# Gives #n coins (at most what the player has) of the kind in coins:temp ctx to the server. Adds the number given to #tot.
function coins:bank/count_give with storage coins:temp ctx
execute if score #n coins.math > #have coins.math run scoreboard players operation #n coins.math = #have coins.math
execute if score #n coins.math matches ..0 run return 0
execute store result storage coins:temp ctx.count int 1 run scoreboard players get #n coins.math
function coins:bank/clear_n with storage coins:temp ctx
scoreboard players operation #d coins.math = #n coins.math
function coins:bank/add_vault with storage coins:temp ctx
scoreboard players operation #tot coins.math += #n coins.math
