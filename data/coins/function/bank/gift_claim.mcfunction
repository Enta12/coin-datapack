# Welcome gift, paid from the vault. Once per player. Block a player or mark them as already gifted with the tags coins.gift_block and coins.gift_done.
execute if entity @s[tag=coins.gift_block] run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The welcome gift is not available for you.","color":"red"}]
execute if entity @s[tag=coins.gift_done] run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You already received your welcome gift.","color":"red"}]
data modify storage coins:temp pick set from storage coins:bank config.gift
execute unless function coins:bank/pick run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The bank has no stock for your gift right now. Come back later.","color":"red"}]
tag @s add coins.gift_done
data modify storage coins:temp ctx.count set from storage coins:bank config.gift.count
scoreboard players operation #d coins.math = #cnt coins.math
scoreboard players operation #d coins.math *= #-1 coins.math
function coins:bank/add_vault with storage coins:temp ctx
function coins:give with storage coins:temp ctx
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Welcome! Here is your gift.","color":"white"}]
