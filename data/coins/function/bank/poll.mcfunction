# Runs only while a bank menu is open (about 30 s after the last click). Nothing runs when nobody uses a teller.
execute as @a[scores={coins.act=1..}] run function coins:bank/act
scoreboard players remove #poll coins.math 1
execute if score #poll coins.math matches 1.. run schedule function coins:bank/poll 2t
