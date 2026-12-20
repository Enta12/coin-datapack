# macro role, state (unaffected, exposed, weathered, oxidized), hand (item held). Waxed (next_weather_age -2) so it never changes.
$summon minecraft:copper_golem ~ ~ ~ {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,weather_state:"$(state)",next_weather_age:-2L,Tags:["coins.teller","coins.role_$(role)"],equipment:{mainhand:{id:"$(hand)",count:1}}}
$summon minecraft:interaction ~ ~ ~ {Tags:["coins.teller","coins.role_$(role)"],width:1.0f,height:1.6f,response:true}
