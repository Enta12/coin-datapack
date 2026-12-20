# Withdraw window: one row per coin type with the number you hold in your account.
function coins:ui/types_set
data modify storage coins:temp ui set value {s:""}
data modify storage coins:temp titer set from storage coins:temp types
scoreboard players set #t coins.math 0
function coins:ui/wloop
data modify storage coins:temp fin set value {}
data modify storage coins:temp fin.s set from storage coins:temp ui.s
function coins:ui/show_withdraw with storage coins:temp fin
