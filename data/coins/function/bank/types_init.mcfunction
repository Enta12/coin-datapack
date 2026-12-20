# Accounts are per coin type. types.<type>.deposits is the total held in accounts of that type (a part of the vault stock of that type).
data modify storage coins:bank types set value {diamond:{deposits:0},gold:{deposits:0},iron:{deposits:0},copper:{deposits:0}}
