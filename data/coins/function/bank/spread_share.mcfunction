# #t = this kind's share of #bw coins: #bw x stock / total stock, rounded up with the chance of the remainder.
scoreboard players operation #x coins.math = #bw coins.math
scoreboard players operation #x coins.math *= #pv coins.math
scoreboard players operation #t coins.math = #x coins.math
scoreboard players operation #t coins.math /= #total coins.math
scoreboard players operation #x coins.math %= #total coins.math
execute store result score #roll coins.math run random value 0..1000000
scoreboard players operation #roll coins.math %= #total coins.math
execute if score #roll coins.math < #x coins.math run scoreboard players add #t coins.math 1
