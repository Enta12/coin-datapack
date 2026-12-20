$data modify storage coins:temp row.portrait set from storage coins:bank kinds.$(key).portrait
$data modify storage coins:temp row.type set from storage coins:bank kinds.$(key).type
$scoreboard players add @s coins.b.$(key) 0
$execute store result storage coins:temp row.bal int 1 run scoreboard players get @s coins.b.$(key)
