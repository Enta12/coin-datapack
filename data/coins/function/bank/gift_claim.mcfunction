# Welcome gift, paid from the vault. Once per player. Scoreboard coins.gift: 0 or unset = can claim, 1 = received, 2 = blocked (works for offline players too).
execute if score @s coins.gift matches 2 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The welcome gift is not available for you.","color":"red"}]
execute if score @s coins.gift matches 1 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You already received your welcome gift.","color":"red"}]
data modify storage coins:temp pick set from storage coins:bank config.gift
function coins:bank/gift_value with storage coins:temp pick
scoreboard players operation #amt coins.math = #rem coins.math
# The gift is paid in value: coins of its type first, then smaller coins (iron, then copper) when the type runs short.
data modify storage coins:temp plan set value []
execute if data storage coins:bank config.gift{type:"diamond"} run function coins:admin/plan_type {type:"diamond"}
execute if data storage coins:bank config.gift{type:"diamond"} run function coins:admin/plan_type {type:"gold"}
execute if data storage coins:bank config.gift{type:"gold"} run function coins:admin/plan_type {type:"gold"}
execute unless data storage coins:bank config.gift{type:"iron"} unless data storage coins:bank config.gift{type:"copper"} run function coins:admin/plan_type {type:"iron"}
execute if data storage coins:bank config.gift{type:"iron"} run function coins:admin/plan_type {type:"iron"}
function coins:admin/plan_type {type:"copper"}
execute if score #rem coins.math matches 1.. run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The bank cannot pay your gift right now: the vault is short by ","color":"red"},{"score":{"name":"#rem","objective":"coins.math"},"color":"gold"},{"text":" copper value. Ask an admin to add coins to the server.","color":"red"}]
scoreboard players set @s coins.gift 1
data modify storage coins:temp piter set from storage coins:temp plan
function coins:admin/pay_loop
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Welcome! Here is your gift.","color":"white"}]
