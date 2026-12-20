# Welcome gift, paid from the vault. Once per player. Scoreboard coins.gift: 0 or unset = can claim, 1 = received, 2 = blocked (works for offline players too).
execute if score @s coins.gift matches 2 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The welcome gift is not available for you.","color":"red"}]
execute if score @s coins.gift matches 1 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You already received your welcome gift.","color":"red"}]
data modify storage coins:temp pick set from storage coins:bank config.gift
execute unless function coins:bank/pick run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The bank cannot pay your gift right now: it needs ","color":"red"},{"score":{"name":"#cnt","objective":"coins.math"},"color":"gold"},{"text":" free coins of one kind and has ","color":"red"},{"score":{"name":"#free","objective":"coins.math"},"color":"gold"},{"text":" (coins in the vault minus what players keep in their accounts). Ask an admin.","color":"red"}]
scoreboard players set @s coins.gift 1
data modify storage coins:temp ctx.count set from storage coins:bank config.gift.count
scoreboard players operation #d coins.math = #cnt coins.math
scoreboard players operation #d coins.math *= #-1 coins.math
function coins:bank/add_vault with storage coins:temp ctx
function coins:give with storage coins:temp ctx
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Welcome! Here is your gift.","color":"white"}]
