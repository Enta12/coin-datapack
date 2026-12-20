# coins:temp wrow.type = coin type. Takes #n coins of that type, each one costs its value from the balance. The coins come from whichever portraits the vault holds.
function coins:bank/withdraw_cap with storage coins:temp wrow
execute if score #want coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Your balance is too low for this coin.","color":"red"}]
scoreboard players operation #asked coins.math = #want coins.math
scoreboard players set #tot coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
function coins:bank/wt_loop
execute if score #tot coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The vault has none of this coin right now.","color":"yellow"}]
scoreboard players operation #cost coins.math = #tot coins.math
scoreboard players operation #cost coins.math *= #wv coins.math
scoreboard players operation @s coins.bal -= #cost coins.math
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Withdrew ","color":"white"},{"score":{"name":"#tot","objective":"coins.math"},"color":"gold"},{"text":" coin(s), ","color":"white"},{"score":{"name":"#cost","objective":"coins.math"},"color":"gold"},{"text":" copper value.","color":"white"}]
execute if score #want coins.math matches 1.. run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The vault ran short of this coin, the rest stays in your balance.","color":"yellow"}]
