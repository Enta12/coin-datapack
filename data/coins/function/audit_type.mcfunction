# macro type. Accounts of a type are backed by the vault stock of that type.
function coins:bank/type_free with storage coins:temp arow
$execute store result score #td coins.math run data get storage coins:bank types.$(type).deposits
$tellraw @s [{"text":" ◦ $(type) accounts ","color":"gray"},{"score":{"name":"#td","objective":"coins.math"},"color":"gold"},{"text":", free stock ","color":"gray"},{"score":{"name":"#free","objective":"coins.math"},"color":"gold"}]
execute if score #free coins.math matches ..-1 run tellraw @s {"text":"   PROBLEM: accounts hold more than the vault stock.","color":"red"}
