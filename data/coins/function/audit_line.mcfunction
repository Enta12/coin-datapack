$execute store result score #s coins.math run data get storage coins:bank kinds.$(key).supply
$execute store result score #v coins.math run data get storage coins:bank kinds.$(key).vault
scoreboard players operation #o coins.math = #s coins.math
scoreboard players operation #o coins.math -= #v coins.math
$tellraw @s [{"text":" • $(key): supply ","color":"white"},{"score":{"name":"#s","objective":"coins.math"},"color":"gold"},{"text":", vault ","color":"gray"},{"score":{"name":"#v","objective":"coins.math"},"color":"gold"},{"text":", outside the bank ","color":"gray"},{"score":{"name":"#o","objective":"coins.math"},"color":"gold"}]
execute if score #v coins.math > #s coins.math run tellraw @s {"text":"   PROBLEM: the vault holds more than the supply.","color":"red"}
$execute store result score #kv coins.math run data get storage coins:bank kinds.$(key).value
scoreboard players operation #kv coins.math *= #v coins.math
scoreboard players operation #vv coins.math += #kv coins.math
