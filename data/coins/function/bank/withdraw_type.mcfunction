# coins:temp wrow.type = coin type. Takes #n coins of that type from the player's account and gives them, from whichever portraits the vault holds.
data modify storage coins:temp wrow.grp set from storage coins:temp wrow.type
function coins:bank/withdraw_cap with storage coins:temp wrow
execute if score #want coins.math matches ..0 run return run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You have none of these coins in your account.","color":"red"}]
scoreboard players set #tot coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
function coins:bank/wt_loop
scoreboard players operation #d coins.math = #tot coins.math
scoreboard players operation #d coins.math *= #-1 coins.math
function coins:bank/add_tdep with storage coins:temp wrow
function coins:bank/withdraw_pay with storage coins:temp wrow
tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Withdrew ","color":"white"},{"score":{"name":"#tot","objective":"coins.math"},"color":"gold"},{"text":" coin(s).","color":"white"}]
execute if score #want coins.math matches 1.. run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"The vault ran short, so part of your balance stays in your account until the bank has more coins.","color":"yellow"}]
