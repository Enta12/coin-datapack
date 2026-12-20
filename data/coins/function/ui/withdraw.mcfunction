# Withdraw window: one row per coin type. Every coin costs its value from your balance (copper value).
function coins:ui/types_set
data modify storage coins:temp ui set value {s:""}
data modify storage coins:temp titer set from storage coins:temp types
scoreboard players set #t coins.math 0
function coins:ui/wloop
data modify storage coins:temp fin set value {}
scoreboard players add @s coins.bal 0
execute store result storage coins:temp fin.bal int 1 run scoreboard players get @s coins.bal
data modify storage coins:temp fin.s set from storage coins:temp ui.s
function coins:ui/show_withdraw with storage coins:temp fin
