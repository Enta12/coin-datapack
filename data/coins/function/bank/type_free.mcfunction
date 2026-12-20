# macro type. #free = stock of this coin type physically in the vault (every kind of the group). Like a real bank, the bank pays gifts, bonuses, exchanges and admin withdrawals from the whole vault; accounts are only promises, so players can withdraw only while the vault holds the coins.
scoreboard players set #free coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
$data modify storage coins:temp frow set value {type:"$(type)"}
function coins:admin/free_loop
