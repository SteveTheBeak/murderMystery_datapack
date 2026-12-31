#JESTER WIN | called from mm:game/immediate_end
title @a title {"text":"Jester Wins!","color":"light_purple","bold":true}
title @a subtitle [{"text":"The Jester Was: ","color":"gold"},{"selector":"@a[tag=mm_was_jester]","color":"light_purple","bold":true}]
tellraw @a {"text":"The detective shot the jester, and the jester won!","color":"light_purple"}
tellraw @a [{"text":"Murderers: ","color":"red"},{"selector":"@a[tag=mm_was_murderer]","color":"red"}]
execute at @a run playsound minecraft:entity.witch.celebrate master @a ~ ~ ~ 3 0.6

execute unless score DebugMode config matches 1 run scoreboard players add @a[tag=mm_was_jester] WinsJester 1
execute unless score DebugMode config matches 1 run scoreboard players add @a[tag=mm_was_jester] WinsTotal 1

#If the mutant is still alive when the jester wins, show that they lost
execute if entity @a[team=mutant] run tellraw @a {"text":"The Mutant is still alive and lost the challenge!","color":"dark_green"}
execute if entity @a[team=mutant] run tellraw @a [{"text":"The Mutant was: ","color":"dark_green"},{"selector":"@a[tag=mm_was_mutant]","color":"dark_green"}]