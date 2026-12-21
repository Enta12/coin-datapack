# macro key, type (account group). Adds the stock of this kind to #total when it belongs to the type.
scoreboard players set #pv coins.math 0
$execute if data storage coins:bank kinds.$(key){grp:"$(type)"} store result score #pv coins.math run data get storage coins:bank kinds.$(key).vault
scoreboard players operation #total coins.math += #pv coins.math
