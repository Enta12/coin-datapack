# Pays the amount from the free stock (vault minus accounts), biggest coins first. Nothing is paid unless the exact amount can be made.
scoreboard players operation #rem coins.math = @s coins.amt
scoreboard players operation #amt coins.math = @s coins.amt
execute if score #rem coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Choose an amount first.","color":"red"}]
data modify storage coins:temp plan set value []
function coins:admin/plan_type {type:"diamond"}
function coins:admin/plan_type {type:"gold"}
function coins:admin/plan_type {type:"iron"}
function coins:admin/plan_type {type:"copper"}
function coins:admin/plan_type {type:"copper_exposed"}
function coins:admin/plan_type {type:"copper_weathered"}
function coins:admin/plan_type {type:"copper_oxidized"}
execute if score #rem coins.math matches 1.. run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The server stock cannot make this amount exactly. Missing ","color":"red"},{"score":{"name":"#rem","objective":"coins.math"},"color":"gold"},{"text":" copper value.","color":"red"}]
data modify storage coins:temp piter set from storage coins:temp plan
function coins:admin/pay_loop
execute store result storage coins:temp logv.amount int 1 run scoreboard players get #amt coins.math
data modify storage coins:bank log append value {event:"admin_withdraw"}
function coins:admin/log with storage coins:temp logv
scoreboard players set @s coins.amt 0
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Withdrew ","color":"white"},{"score":{"name":"#amt","objective":"coins.math"},"color":"gold"},{"text":" copper value from the server account.","color":"white"}]
