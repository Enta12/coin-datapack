$data modify storage coins:temp ctx set value {key:"$(key)"}
function coins:bank/resolve2 with storage coins:temp ctx
function coins:bank/deposit_kind with storage coins:temp ctx
