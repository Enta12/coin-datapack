# coins:temp wrow.type = coin type. Takes #n coins of that type from the player's account, kind after kind, and gives them.
scoreboard players operation #want coins.math = #n coins.math
scoreboard players set #tot coins.math 0
data modify storage coins:temp iter set from storage coins:bank order
function coins:bank/wt_loop
execute if score #tot coins.math matches ..0 run tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"You have none of these coins in your account.","color":"red"}]
