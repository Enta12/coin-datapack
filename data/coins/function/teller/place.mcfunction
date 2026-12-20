# /function coins:teller/place {role:"account"}  -- roles: account (deposit, withdraw, bonus), exchange, gift, admin (admins withdraw from the server stock)
# Run it where the teller should stand (the panel runs it at a player). Remove a teller with: kill @e[tag=coins.teller,distance=..3]
$data modify storage coins:temp placerole set value "$(role)"
execute if data storage coins:temp {placerole:"admin"} run return run function coins:teller/place_admin
$summon minecraft:copper_golem ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,Tags:["coins.teller","coins.role_$(role)"],CustomName:{text:"Teller ($(role))",color:"gold"},CustomNameVisible:1b}
$summon minecraft:interaction ~ ~ ~ {Tags:["coins.teller","coins.role_$(role)"],width:1.0f,height:1.6f,response:true}
schedule function coins:teller/idle 20t replace
