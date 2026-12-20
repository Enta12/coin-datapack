$data modify storage coins:temp wrow set value {type:"$(idx)"}
$data modify storage coins:temp wrow.type set from storage coins:temp types[$(idx)].type
function coins:bank/withdraw_type
