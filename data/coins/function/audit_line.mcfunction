$execute store result score #s coins.math run data get storage coins:bank kinds.$(key).supply
$execute store result score #v coins.math run data get storage coins:bank kinds.$(key).vault
$execute store result score #d coins.math run data get storage coins:bank kinds.$(key).deposits
scoreboard players operation #o coins.math = #s coins.math
scoreboard players operation #o coins.math -= #v coins.math
scoreboard players operation #f coins.math = #v coins.math
scoreboard players operation #f coins.math -= #d coins.math
$tellraw @s [{"text":" • $(key): supply ","color":"white"},{"score":{"name":"#s","objective":"coins.math"},"color":"gold"},{"text":", vault ","color":"gray"},{"score":{"name":"#v","objective":"coins.math"},"color":"gold"},{"text":" (accounts ","color":"gray"},{"score":{"name":"#d","objective":"coins.math"},"color":"gold"},{"text":", free ","color":"gray"},{"score":{"name":"#f","objective":"coins.math"},"color":"gold"},{"text":"), outside ","color":"gray"},{"score":{"name":"#o","objective":"coins.math"},"color":"gold"}]
execute if score #v coins.math > #s coins.math run tellraw @s {"text":"   PROBLEM: the vault holds more than the supply.","color":"red"}
execute if score #d coins.math > #v coins.math run tellraw @s {"text":"   PROBLEM: accounts hold more than the vault.","color":"red"}
