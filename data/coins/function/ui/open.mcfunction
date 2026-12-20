# Builds the window of the player's role (1 deposit, 2 withdraw, 3 exchange, 4 donate) with one button per coin kind.
scoreboard players enable @s coins.act
scoreboard players add @s coins.sel 0
data modify storage coins:temp ui set value {s:""}
data modify storage coins:temp iter set from storage coins:bank order
scoreboard players set #i coins.math 0
function coins:ui/loop
data modify storage coins:temp fin set value {}
data modify storage coins:temp fin.s set from storage coins:temp ui.s
execute if score @s coins.role matches 1 run function coins:ui/show_deposit with storage coins:temp fin
execute if score @s coins.role matches 2 run function coins:ui/show_withdraw with storage coins:temp fin
execute if score @s coins.role matches 4 run function coins:ui/show_donate with storage coins:temp fin
execute if score @s coins.role matches 3 if score @s coins.sel matches 0 run function coins:ui/show_give with storage coins:temp fin
execute if score @s coins.role matches 3 if score @s coins.sel matches 1.. run function coins:ui/show_take with storage coins:temp fin
