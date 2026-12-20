# Admin counter, like the Muerte shop: a desert cleric villager that does not move, and a click zone in front of it.
execute positioned ^ ^ ^1.5 run summon minecraft:interaction ~ ~ ~ {Tags:["coins.teller","coins.role_admin"],width:1.4f,height:2.2f,response:true}
execute positioned ^ ^ ^1.5 run summon minecraft:villager ~ ~ ~ {Tags:["coins.teller","coins.role_admin","coins.admin_villager"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Silent:1b,VillagerData:{type:"minecraft:desert",profession:"minecraft:cleric",level:5},CustomName:{text:"Server bank",color:"gold"},CustomNameVisible:1b,Offers:{Recipes:[]}}
execute positioned ^ ^ ^1.5 as @e[type=minecraft:villager,tag=coins.admin_villager,distance=..0.5] at @s run rotate @s facing entity @p eyes
