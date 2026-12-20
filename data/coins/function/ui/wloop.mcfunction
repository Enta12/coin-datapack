execute unless data storage coins:temp titer[0] run return 0
data modify storage coins:temp wrow set from storage coins:temp titer[0]
data remove storage coins:temp titer[0]
scoreboard players set #tt coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
function coins:ui/tt_loop
execute store result storage coins:temp wrow.bal int 1 run scoreboard players get #tt coins.math
scoreboard players operation #c coins.math = #t coins.math
scoreboard players add #c coins.math 2000
execute store result storage coins:temp wrow.w1 int 1 run scoreboard players get #c coins.math
scoreboard players add #c coins.math 1000
execute store result storage coins:temp wrow.w10 int 1 run scoreboard players get #c coins.math
function coins:ui/piece_withdraw with storage coins:temp wrow
scoreboard players add #t coins.math 1
function coins:ui/wloop
