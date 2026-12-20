# /function coins:issue {portrait:"Name",type:"gold"}
# Issues one new coin kind. The supply is fixed here and never changes afterwards.
# Total value = config.mint.total (copper). The server vault gets config.mint.server, the admin running this gets the rest.
$data modify storage coins:temp issue set value {portrait:"$(portrait)",type:"$(type)",key:"$(portrait)_$(type)"}
$execute store result score #val coins.math run data get storage coins:bank config.values.$(type)
execute if score #val coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Unknown type. Use gold, iron, diamond, copper, copper_exposed, copper_weathered or copper_oxidized.","color":"red"}]
$execute if data storage coins:bank kinds.$(portrait)_$(type) run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"$(portrait) $(type) was already issued. A kind is issued once.","color":"red"}]
execute store result score #total coins.math run data get storage coins:bank config.mint.total
execute store result score #server coins.math run data get storage coins:bank config.mint.server
scoreboard players operation #supply coins.math = #total coins.math
scoreboard players operation #supply coins.math /= #val coins.math
scoreboard players operation #vault coins.math = #server coins.math
scoreboard players operation #vault coins.math /= #val coins.math
scoreboard players operation #admin coins.math = #supply coins.math
scoreboard players operation #admin coins.math -= #vault coins.math
execute store result storage coins:temp issue.value int 1 run scoreboard players get #val coins.math
execute store result storage coins:temp issue.supply int 1 run scoreboard players get #supply coins.math
execute store result storage coins:temp issue.vault int 1 run scoreboard players get #vault coins.math
execute store result storage coins:temp issue.admin int 1 run scoreboard players get #admin coins.math
function coins:issue_register with storage coins:temp issue
