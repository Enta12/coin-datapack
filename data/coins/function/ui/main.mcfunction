# Main window: everything the bank offers. The gift and the bonus only show when the player can still get them.
data modify storage coins:temp ui set value {s:""}
function coins:ui/b_withdraw
function coins:ui/b_exchange
function coins:ui/b_donate
execute unless score @s coins.gift matches 1.. run function coins:ui/b_gift
scoreboard players add @s coins.claimed 0
execute store result score #ver coins.math run data get storage coins:bank bonus_version
execute if score @s coins.claimed < #ver coins.math run function coins:ui/b_bonus
execute if entity @s[tag=coins.admin] run function coins:ui/b_admin
data modify storage coins:temp fin set value {}
data modify storage coins:temp fin.s set from storage coins:temp ui.s
function coins:ui/show_main with storage coins:temp fin
