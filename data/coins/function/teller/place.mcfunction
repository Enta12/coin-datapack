# /function coins:teller/place
# One teller: a copper golem (random oxidation stage, waxed so it never changes) with a click zone. Run it where it should stand.
# Remove one with: /kill @e[tag=coins.teller,distance=..3]
execute store result score #r coins.math run random value 0..3
execute if score #r coins.math matches 0 run summon minecraft:copper_golem ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,weather_state:"unaffected",next_weather_age:-2L,Tags:["coins.teller"]}
execute if score #r coins.math matches 1 run summon minecraft:copper_golem ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,weather_state:"exposed",next_weather_age:-2L,Tags:["coins.teller"]}
execute if score #r coins.math matches 2 run summon minecraft:copper_golem ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,weather_state:"weathered",next_weather_age:-2L,Tags:["coins.teller"]}
execute if score #r coins.math matches 3 run summon minecraft:copper_golem ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,weather_state:"oxidized",next_weather_age:-2L,Tags:["coins.teller"]}
summon minecraft:interaction ~ ~ ~ {Tags:["coins.teller"],width:1.0f,height:1.6f,response:true}
schedule function coins:teller/idle 20t replace
