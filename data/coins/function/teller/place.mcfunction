# /function coins:teller/place {role:"account"}  -- roles: account (deposit, withdraw, bonus), exchange, gift, admin (admins withdraw from the server stock)
$summon minecraft:copper_golem ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,Tags:["coins.teller","coins.role_$(role)"],CustomName:{text:"Teller ($(role))",color:"gold"},CustomNameVisible:1b}
schedule function coins:teller/idle 20t replace
