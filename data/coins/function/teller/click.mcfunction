advancement revoke @s only coins:teller_click
execute at @s as @e[type=minecraft:copper_golem,tag=coins.teller,sort=nearest,limit=1,distance=..8] run tag @s add coins.cur
execute if entity @e[type=minecraft:copper_golem,tag=coins.cur,tag=coins.role_account] run scoreboard players set @s coins.role 1
execute if entity @e[type=minecraft:copper_golem,tag=coins.cur,tag=coins.role_exchange] run scoreboard players set @s coins.role 2
execute if entity @e[type=minecraft:copper_golem,tag=coins.cur,tag=coins.role_gift] run scoreboard players set @s coins.role 3
execute if entity @e[type=minecraft:copper_golem,tag=coins.cur,tag=coins.role_admin] run scoreboard players set @s coins.role 4
tag @e[type=minecraft:copper_golem,tag=coins.cur] remove coins.cur
scoreboard players enable @s coins.act
scoreboard players set #poll coins.math 300
schedule function coins:bank/poll 2t replace
function coins:bank/show
