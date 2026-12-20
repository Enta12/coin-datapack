advancement revoke @s only coins:teller_click
# The advancement fires for any entity: only go on when a teller is right there.
execute at @s unless entity @e[tag=coins.teller,distance=..4] run return 0
scoreboard players set @s coins.screen 0
scoreboard players enable @s coins.act
scoreboard players set #poll coins.math 300
schedule function coins:bank/poll 2t replace
function coins:ui/open
