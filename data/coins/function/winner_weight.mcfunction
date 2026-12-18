# /function coins:winner_weight {portrait:"Name",value:3}
# Share of the draw for this winner (0 leaves them out). Wins add 1 each, this sets it by hand.
$execute store result storage coins:weights "$(portrait)" int 1 run scoreboard players set #w coins.math $(value)
$tellraw @s [{"text":"[Coins] ","color":"gold","bold":true},{"text":"$(portrait)","color":"white"},{"text":" weight set to $(value).","color":"gray"}]
