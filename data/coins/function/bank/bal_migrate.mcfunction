# One time: the older per-type accounts (coins.a.<type>, counted in coins) become one balance in copper value (coins.bal).
function coins:bank/bal_mig_type {type:"diamond"}
function coins:bank/bal_mig_type {type:"gold"}
function coins:bank/bal_mig_type {type:"iron"}
function coins:bank/bal_mig_type {type:"copper"}
data modify storage coins:bank bal_migrated set value 1b
