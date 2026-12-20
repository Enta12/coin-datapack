# Handles the buttons of the bank window (/trigger coins.act). It runs all the time, because a window can stay open for as long as the player likes. The check is one cheap selector.
execute as @a[scores={coins.act=1..}] run function coins:bank/act
schedule function coins:bank/poll 2t
