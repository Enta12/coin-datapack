$data modify storage coins:temp portrait set from storage coins:temp pool[$(index)]
data modify storage coins:temp type set value "netherite"
data modify storage coins:temp count set value 1
function coins:give with storage coins:temp
$data remove storage coins:temp pool[$(index)]
