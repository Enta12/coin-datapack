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
scoreboard players add #c coins.math 1000
execute store result storage coins:temp row.d1 int 1 run scoreboard players get #c coins.math
scoreboard players add #c coins.math 1000
execute store result storage coins:temp row.sel int 1 run scoreboard players get #c coins.math
scoreboard players add #c coins.math 1000
execute store result storage coins:temp row.take int 1 run scoreboard players get #c coins.math
scoreboard players add #c coins.math 3000
execute store result storage coins:temp row.d10 int 1 run scoreboard players get #c coins.math
function coins:ui/row_fetch with storage coins:temp row
execute if score @s coins.role matches 1 run function coins:ui/piece_deposit with storage coins:temp row
execute if score @s coins.role matches 2 run function coins:ui/piece_withdraw with storage coins:temp row
execute if score @s coins.role matches 4 run function coins:ui/piece_donate with storage coins:temp row
execute if score @s coins.role matches 3 if score @s coins.sel matches 0 run function coins:ui/piece_give with storage coins:temp row
execute if score @s coins.role matches 3 if score @s coins.sel matches 1.. run function coins:ui/piece_take with storage coins:temp row
scoreboard players add #i coins.math 1
function coins:ui/loop
