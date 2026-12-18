scoreboard players set #w coins.math 1
$execute if data storage coins:weights "$(portrait)" store result score #w coins.math run data get storage coins:weights "$(portrait)"
function coins:draw/push
