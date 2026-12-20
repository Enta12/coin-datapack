# macro type. #free = stock of this coin type the bank can hand out: vault of every kind of the type minus what is held in accounts.
scoreboard players set #free coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
$data modify storage coins:temp frow set value {type:"$(type)"}
function coins:admin/free_loop
$execute store result score #td coins.math run data get storage coins:bank types.$(type).deposits
scoreboard players operation #free coins.math -= #td coins.math
