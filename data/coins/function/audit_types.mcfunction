execute unless data storage coins:temp titer[0] run return 0
data modify storage coins:temp arow set value {}
data modify storage coins:temp arow.type set from storage coins:temp titer[0].type
data remove storage coins:temp titer[0]
function coins:audit_type with storage coins:temp arow
function coins:audit_types
