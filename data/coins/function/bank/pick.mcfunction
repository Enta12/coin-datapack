# Input: coins:temp pick {type:"gold",count:10}. Picks a random coin kind of that type with enough free stock into coins:temp ctx.
# Returns 1 on success, 0 when no kind has enough stock.
data modify storage coins:temp cand set value []
execute store result score #cnt coins.math run data get storage coins:temp pick.count
function coins:bank/pick_free with storage coins:temp pick
execute if score #free coins.math < #cnt coins.math run return 0
# type_free uses the same iterator, so it is filled only now
data modify storage coins:temp iter set from storage coins:bank order
function coins:bank/pick_loop
execute store result score #n coins.math run data get storage coins:temp cand
execute if score #n coins.math matches 0 run return 0
execute store result score #r coins.math run random value 0..1000000
scoreboard players operation #r coins.math %= #n coins.math
data modify storage coins:temp pickidx set value {}
execute store result storage coins:temp pickidx.i int 1 run scoreboard players get #r coins.math
data modify storage coins:temp ctx set value {}
function coins:bank/pick_get with storage coins:temp pickidx
return 1
