scoreboard objectives add coins.math dummy
scoreboard objectives add coins.act trigger
scoreboard objectives add coins.sel dummy
scoreboard objectives add coins.screen dummy
scoreboard objectives add coins.claimed dummy
scoreboard objectives add coins.gift dummy
scoreboard objectives add coins.amt dummy
scoreboard objectives add coins.a.diamond dummy
scoreboard objectives add coins.a.gold dummy
scoreboard objectives add coins.a.iron dummy
scoreboard objectives add coins.a.copper dummy
scoreboard objectives add coins.a.copper_exposed dummy
scoreboard objectives add coins.a.copper_weathered dummy
scoreboard objectives add coins.a.copper_oxidized dummy
scoreboard players set #1000 coins.math 1000
scoreboard players set #-1 coins.math -1
execute unless data storage coins:winners list run data modify storage coins:winners list set value []
execute unless data storage coins:bank config run function coins:bank/init
execute unless data storage coins:bank types run function coins:bank/types_init
schedule function coins:teller/idle 20t
