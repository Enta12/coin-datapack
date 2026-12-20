# Opens what the teller the player used offers. Roles: 1 deposit, 2 withdraw, 3 exchange, 4 donate (windows), 5 gift, 6 bonus (direct), 7 admin (window).
execute if score @s coins.role matches 1..4 run function coins:ui/open
execute if score @s coins.role matches 5 run function coins:bank/gift_claim
execute if score @s coins.role matches 6 run function coins:bonus/claim
execute if score @s coins.role matches 7 run function coins:admin/menu
