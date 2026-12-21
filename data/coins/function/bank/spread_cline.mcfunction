# macro key, type (account group).
scoreboard players set #pv coins.math 0
$execute if data storage coins:bank kinds.$(key){grp:"$(type)"} store result score #pv coins.math run data get storage coins:bank kinds.$(key).vault
execute if score #pv coins.math matches 1.. run scoreboard players add #k coins.math 1
