$execute store result score #pv coins.math run data get storage coins:bank kinds.$(key).vault
$execute store result score #pd coins.math run data get storage coins:bank kinds.$(key).deposits
scoreboard players operation #pv coins.math -= #pd coins.math
$execute if data storage coins:bank kinds.$(key){type:"$(type)"} if score #pv coins.math >= #cnt coins.math run data modify storage coins:temp cand append value "$(key)"
