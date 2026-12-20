# macro key. The account group of a kind: every copper stage shares one "copper" account, other types are their own group.
$data modify storage coins:bank kinds.$(key).grp set from storage coins:bank kinds.$(key).type
$execute if data storage coins:bank kinds.$(key){type:"copper_exposed"} run data modify storage coins:bank kinds.$(key).grp set value "copper"
$execute if data storage coins:bank kinds.$(key){type:"copper_weathered"} run data modify storage coins:bank kinds.$(key).grp set value "copper"
$execute if data storage coins:bank kinds.$(key){type:"copper_oxidized"} run data modify storage coins:bank kinds.$(key).grp set value "copper"
