# /function coins:adopt {portrait:"Name",type:"gold",supply:50}
# Registers coins that already exist from before the bank (given with coins:give). supply = how many of this kind exist in the whole world.
# Run it again for the same kind to raise its supply when you find more old coins. Logged.
$data modify storage coins:temp adopt set value {portrait:"$(portrait)",type:"$(type)",key:"$(portrait)_$(type)",supply:$(supply)}
$execute store result score #val coins.math run data get storage coins:bank config.values.$(type)
execute if score #val coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Unknown type. Use gold, iron, diamond, copper, copper_exposed, copper_weathered or copper_oxidized.","color":"red"}]
execute store result storage coins:temp adopt.value int 1 run scoreboard players get #val coins.math
$execute if data storage coins:bank kinds.$(portrait)_$(type) run return run function coins:adopt_raise with storage coins:temp adopt
function coins:adopt_register with storage coins:temp adopt
