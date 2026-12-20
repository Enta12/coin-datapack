# Opens the window of the screen the player is on (coins.screen): 0 main, 2 withdraw, 3 exchange, 4 donate, 7 admin.
scoreboard players enable @s coins.act
scoreboard players add @s coins.sel 0
scoreboard players add @s coins.screen 0
execute if score @s coins.screen matches 0 run return run function coins:ui/main
execute if score @s coins.screen matches 2 run return run function coins:ui/withdraw
execute if score @s coins.screen matches 7 run return run function coins:admin/menu
data modify storage coins:temp ui set value {s:""}
data modify storage coins:temp iter set from storage coins:bank order
scoreboard players set #i coins.math 0
function coins:ui/loop
data modify storage coins:temp fin set value {}
data modify storage coins:temp fin.s set from storage coins:temp ui.s
execute if score @s coins.screen matches 4 run function coins:ui/show_donate with storage coins:temp fin
execute if score @s coins.screen matches 3 if score @s coins.sel matches 0 run function coins:ui/show_give with storage coins:temp fin
execute if score @s coins.screen matches 3 if score @s coins.sel matches 1.. run function coins:ui/show_take with storage coins:temp fin
