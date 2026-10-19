execute if data storage coins:temp {rest:""} run return 0
data modify storage coins:temp char set string storage coins:temp rest 0 1
data modify storage coins:temp rest set string storage coins:temp rest 1
function coins:model/lower
function coins:model/append with storage coins:temp
function coins:model/build
