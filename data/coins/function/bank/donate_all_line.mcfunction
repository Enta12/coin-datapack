$data modify storage coins:temp ctx set value {key:"$(key)"}
function coins:bank/resolve2 with storage coins:temp ctx
scoreboard players set #n coins.math 1000000
function coins:bank/donate_quiet
