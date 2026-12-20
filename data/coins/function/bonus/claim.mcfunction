# Runs as the player. Pays the highest tier reached into the player's account (of the tier's coin type), from the free stock.
scoreboard players add @s coins.claimed 0
execute store result score #ver coins.math run data get storage coins:bank bonus_version
execute if score @s coins.claimed >= #ver coins.math run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"No bonus to claim.","color":"red"}]
scoreboard players set #bal coins.math 0
function coins:ui/types_set
data modify storage coins:temp titer set from storage coins:temp types
function coins:bonus/total_loop
data remove storage coins:temp pick
data modify storage coins:temp titer set from storage coins:bank config.tiers
function coins:bonus/tier_loop
execute unless data storage coins:temp pick run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Your balance does not reach a bonus tier.","color":"red"}]
execute unless function coins:bank/pick run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The bonus stock is empty for now.","color":"red"}]
scoreboard players operation @s coins.claimed = #ver coins.math
function coins:bonus/credit with storage coins:temp ctx
scoreboard players operation #d coins.math = #cnt coins.math
function coins:bank/add_tdep with storage coins:temp ctx
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Bonus paid into your account: ","color":"white"},{"score":{"name":"#cnt","objective":"coins.math"},"color":"gold"},{"text":" ","color":"white"},{"nbt":"ctx.portrait","storage":"coins:temp","color":"white"},{"text":" ","color":"white"},{"nbt":"ctx.type","storage":"coins:temp","color":"gray"}]
