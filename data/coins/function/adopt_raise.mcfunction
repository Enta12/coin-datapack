# macro key, supply. Raises the supply of an existing kind by the given number of old coins.
$execute store result score #s coins.math run data get storage coins:bank kinds.$(key).supply
$scoreboard players add #s coins.math $(supply)
$execute store result storage coins:bank kinds.$(key).supply int 1 run scoreboard players get #s coins.math
$data modify storage coins:bank log append value {event:"adopt_more",key:"$(key)",added:$(supply)}
$tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Added $(supply) to the supply of $(key).","color":"white"}]
