# Admin counter window: build an amount with buttons, then withdraw it from the server's free stock.
execute unless entity @s[tag=coins.admin] run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Only admins can use this counter.","color":"red"}]
scoreboard players enable @s coins.act
scoreboard players add @s coins.amt 0
data modify storage coins:temp amt set value {}
execute store result storage coins:temp amt.v int 1 run scoreboard players get @s coins.amt
function coins:admin/dialog with storage coins:temp amt
