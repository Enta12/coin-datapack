# The taken coin is worth more: r given coins pay one taken coin.
scoreboard players operation #r coins.math = #vt coins.math
scoreboard players operation #r coins.math /= #vg coins.math
scoreboard players operation #take coins.math = #have coins.math
scoreboard players operation #take coins.math /= #r coins.math
execute if score #take coins.math > #free coins.math run scoreboard players operation #take coins.math = #free coins.math
scoreboard players operation #give coins.math = #take coins.math
scoreboard players operation #give coins.math *= #r coins.math
