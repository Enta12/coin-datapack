# macro type. Accounts are promises backed by the vault stock of that type (fractional reserve: the vault does not have to cover every account at once).
function coins:bank/type_free with storage coins:temp arow
$execute store result score #td coins.math run data get storage coins:bank types.$(type).deposits
$tellraw @s [{"text":" ◦ $(type) accounts ","color":"gray"},{"score":{"name":"#td","objective":"coins.math"},"color":"gold"},{"text":", vault stock ","color":"gray"},{"score":{"name":"#free","objective":"coins.math"},"color":"gold"}]
scoreboard players operation #gap coins.math = #td coins.math
scoreboard players operation #gap coins.math -= #free coins.math
execute if score #gap coins.math matches 1.. run tellraw @s [{"text":"   Note: accounts are owed ","color":"yellow"},{"score":{"name":"#gap","objective":"coins.math"},"color":"gold"},{"text":" more than the vault holds. Withdrawals stop when the vault is empty.","color":"yellow"}]
