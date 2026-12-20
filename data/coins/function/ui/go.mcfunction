# Goes to screen #idx: 0 main, 2 withdraw, 3 exchange, 4 donate, 7 admin.
scoreboard players set @s coins.sel 0
scoreboard players operation @s coins.screen = #idx coins.math
function coins:ui/open
