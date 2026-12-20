execute unless data storage coins:temp iter[0] run return 0
data modify storage coins:temp row set value {}
data modify storage coins:temp row.key set from storage coins:temp iter[0]
data remove storage coins:temp iter[0]
scoreboard players operation #c coins.math = #i coins.math
scoreboard players add #c coins.math 1000
execute store result storage coins:temp row.dep int 1 run scoreboard players get #c coins.math
scoreboard players add #c coins.math 1000
execute store result storage coins:temp row.w1 int 1 run scoreboard players get #c coins.math
scoreboard players add #c coins.math 1000
execute store result storage coins:temp row.w10 int 1 run scoreboard players get #c coins.math
scoreboard players operation #c coins.math = #i coins.math
scoreboard players add #c coins.math 4000
execute store result storage coins:temp row.don1 int 1 run scoreboard players get #c coins.math
scoreboard players add #c coins.math 5000
execute store result storage coins:temp row.don10 int 1 run scoreboard players get #c coins.math
scoreboard players add #i coins.math 1
function coins:bank/menu_account_line with storage coins:temp row
function coins:bank/menu_account_loop
