# /function coins:teller/place {role:"deposit"}
# Roles: deposit, withdraw, exchange, donate (give to the server), gift, bonus, admin.
# Run it where the teller should stand. Remove one with: /kill @e[tag=coins.teller,distance=..3]
# Copper golems have 4 oxidation stages, so 7 tellers also hold a different item.
$function coins:teller/spawn_$(role)
schedule function coins:teller/idle 20t replace
