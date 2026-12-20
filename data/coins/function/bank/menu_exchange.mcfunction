tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Exchange: pick the coin you give, then the coin you take. All you can is exchanged at equal value, from the bank's stock.","color":"white"}]
scoreboard players enable @s coins.act
data modify storage coins:temp iter set from storage coins:bank order
scoreboard players set #i coins.math 0
function coins:bank/menu_exchange_loop
