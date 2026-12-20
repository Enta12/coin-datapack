advancement revoke @s only coins:teller_click
# The advancement fires for any entity: only go on when a teller is right there.
execute at @s unless entity @e[tag=coins.teller,distance=..4] run return 0
execute at @s as @e[tag=coins.teller,sort=nearest,limit=1,distance=..8] run tag @s add coins.cur
execute if entity @e[tag=coins.cur,tag=coins.role_deposit] run scoreboard players set @s coins.role 1
execute if entity @e[tag=coins.cur,tag=coins.role_withdraw] run scoreboard players set @s coins.role 2
execute if entity @e[tag=coins.cur,tag=coins.role_exchange] run scoreboard players set @s coins.role 3
execute if entity @e[tag=coins.cur,tag=coins.role_donate] run scoreboard players set @s coins.role 4
execute if entity @e[tag=coins.cur,tag=coins.role_gift] run scoreboard players set @s coins.role 5
execute if entity @e[tag=coins.cur,tag=coins.role_bonus] run scoreboard players set @s coins.role 6
execute if entity @e[tag=coins.cur,tag=coins.role_admin] run scoreboard players set @s coins.role 7
tag @e[tag=coins.cur] remove coins.cur
scoreboard players enable @s coins.act
scoreboard players set #poll coins.math 300
schedule function coins:bank/poll 2t replace
function coins:bank/show
