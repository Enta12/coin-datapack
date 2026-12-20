# Gives every registered kind its account group (older kinds had none).
data modify storage coins:temp giter set from storage coins:bank order
function coins:bank/grp_loop
