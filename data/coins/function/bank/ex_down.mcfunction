# The given coin is worth more: each one pays r coins of the taken kind.
scoreboard players operation #r coins.math = #vg coins.math
scoreboard players operation #r coins.math /= #vt coins.math
scoreboard players operation #give coins.math = #free coins.math
scoreboard players operation #give coins.math /= #r coins.math
execute if score #give coins.math > #have coins.math run scoreboard players operation #give coins.math = #have coins.math
scoreboard players operation #take coins.math = #give coins.math
scoreboard players operation #take coins.math *= #r coins.math
