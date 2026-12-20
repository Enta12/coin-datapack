# Index = position in the coin type list. Takes #n coins of that type from the account.
function coins:ui/types_set
execute store result storage coins:temp act.idx int 1 run scoreboard players get #idx coins.math
function coins:bank/withdraw_idx2 with storage coins:temp act
