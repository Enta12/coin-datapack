# Runs as the admin. idx 0-3 add 1/10/100/1000, 4-7 remove, 8 reset, 9 withdraw.
execute unless entity @s[tag=coins.admin] run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Only admins can use this teller.","color":"red"}]
execute if score #idx coins.math matches 0 run scoreboard players add @s coins.amt 1
execute if score #idx coins.math matches 1 run scoreboard players add @s coins.amt 10
execute if score #idx coins.math matches 2 run scoreboard players add @s coins.amt 100
execute if score #idx coins.math matches 3 run scoreboard players add @s coins.amt 1000
execute if score #idx coins.math matches 4 run scoreboard players remove @s coins.amt 1
execute if score #idx coins.math matches 5 run scoreboard players remove @s coins.amt 10
execute if score #idx coins.math matches 6 run scoreboard players remove @s coins.amt 100
execute if score #idx coins.math matches 7 run scoreboard players remove @s coins.amt 1000
execute if score #idx coins.math matches 8 run scoreboard players set @s coins.amt 0
execute if score @s coins.amt matches ..-1 run scoreboard players set @s coins.amt 0
execute if score #idx coins.math matches 9 run function coins:admin/pay
function coins:admin/menu
