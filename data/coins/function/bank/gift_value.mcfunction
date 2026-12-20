# macro type, count. #rem = value of the gift in copper (count coins of that type).
$execute store result score #rem coins.math run data get storage coins:bank config.values.$(type)
$scoreboard players set #c coins.math $(count)
scoreboard players operation #rem coins.math *= #c coins.math
