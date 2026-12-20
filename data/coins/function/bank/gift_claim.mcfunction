# Welcome gift, paid from the vault. Once per player. Scoreboard coins.gift: 0 or unset = can claim, 1 = received, 2 = blocked (works for offline players too).
execute if score @s coins.gift matches 2 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The welcome gift is not available for you.","color":"red"}]
execute if score @s coins.gift matches 1 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You already received your welcome gift.","color":"red"}]
data modify storage coins:temp pick set from storage coins:bank config.gift
execute store result score #cnt coins.math run data get storage coins:temp pick.count
function coins:bank/pick_free with storage coins:temp pick
execute if score #free coins.math < #cnt coins.math run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The bank cannot pay your gift right now: the vault holds ","color":"red"},{"score":{"name":"#free","objective":"coins.math"},"color":"gold"},{"text":" gold-type coins and the gift needs ","color":"red"},{"score":{"name":"#cnt","objective":"coins.math"},"color":"gold"},{"text":". Ask an admin to add coins to the server.","color":"red"}]
scoreboard players set @s coins.gift 1
# paid in value: coins of this type from any kinds and portraits, in order
data modify storage coins:temp wrow set value {}
data modify storage coins:temp wrow.type set from storage coins:temp pick.type
scoreboard players operation #want coins.math = #cnt coins.math
scoreboard players set #tot coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
function coins:bank/wt_loop
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Welcome! Here is your gift.","color":"white"}]
