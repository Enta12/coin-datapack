# macro type. Plans how many coins of this type to pay: as many as the remaining amount and the free stock allow.
$execute store result score #val coins.math run data get storage coins:bank config.values.$(type)
execute if score #val coins.math matches ..0 run return 0
scoreboard players operation #take coins.math = #rem coins.math
scoreboard players operation #take coins.math /= #val coins.math
execute if score #take coins.math matches ..0 run return 0
scoreboard players set #free coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
$data modify storage coins:temp frow set value {type:"$(type)"}
function coins:admin/free_loop
execute if score #take coins.math > #free coins.math run scoreboard players operation #take coins.math = #free coins.math
execute if score #take coins.math matches ..0 run return 0
scoreboard players operation #paid coins.math = #take coins.math
scoreboard players operation #paid coins.math *= #val coins.math
scoreboard players operation #rem coins.math -= #paid coins.math
data modify storage coins:temp planrow set from storage coins:temp frow
execute store result storage coins:temp planrow.count int 1 run scoreboard players get #take coins.math
data modify storage coins:temp plan append from storage coins:temp planrow
