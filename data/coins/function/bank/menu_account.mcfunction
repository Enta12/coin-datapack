tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Your account","color":"white"}]
scoreboard players enable @s coins.act
data modify storage coins:temp iter set from storage coins:bank order
scoreboard players set #i coins.math 0
function coins:bank/menu_account_loop
tellraw @s [{"text":" ","color":"white"},{"text":"[claim version bonus]","color":"light_purple","click_event":{"action":"run_command","command":"/trigger coins.act set 7000"},"hover_event":{"action":"show_text","value":"Once per version bonus, paid from the bank's stock."}}]
tellraw @s [{"text":" ","color":"white"},{"text":"[give ALL my coins to the server]","color":"red","click_event":{"action":"run_command","command":"/trigger coins.act set 10000"},"hover_event":{"action":"show_text","value":"Every bank coin in your inventory goes to the server. Coins in your account stay yours."}}]
