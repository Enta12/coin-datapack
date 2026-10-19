# @description Coins help
tellraw @s [{"text":"[Coins] ","color":"gold","bold":true},{"text":"Help","color":"white"}]
tellraw @s [{"text":" • ","color":"gray"},{"text":"/function coins:give {count:N,portrait:\"<name>\",type:\"<type>\"}","color":"white","clickEvent":{"action":"suggest_command","value":"/function coins:give {count:10,portrait:\"Yasuu19\",type:\"gold\"}"},"hoverEvent":{"action":"show_text","value":"Any portrait name. One distinct coin per name and type."}}]
tellraw @s [{"text":" • Types: ","color":"white"},{"text":"gold","color":"#FFD700"},{"text":", ","color":"gray"},{"text":"iron","color":"#B0B4BA"},{"text":", ","color":"gray"},{"text":"diamond","color":"#4AEDD9"},{"text":", ","color":"gray"},{"text":"netherite","color":"#C4A4C4"}]
tellraw @s [{"text":" • Copper: ","color":"white"},{"text":"copper","color":"#E0774A"},{"text":", ","color":"gray"},{"text":"copper_exposed","color":"#A67B52"},{"text":", ","color":"gray"},{"text":"copper_weathered","color":"#6E9A72"},{"text":", ","color":"gray"},{"text":"copper_oxidized","color":"#4E9A86"}]
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.5 1
