# /function coins:bonus/open  -- run at each major version change. Each player can then claim one bonus at an account teller.
execute store result score #ver coins.math run data get storage coins:bank bonus_version
scoreboard players add #ver coins.math 1
execute store result storage coins:bank bonus_version int 1 run scoreboard players get #ver coins.math
tellraw @a [{"text":"[Bank] ","color":"gold","bold":true},{"text":"A new version bonus is available. Claim it at an account teller.","color":"white"}]
