#MUTANT WIN | called from mm:game/immediate_end
title @a title {"text":"Mutant Wins!","color":"dark_green","bold":true}
title @a subtitle [{"text":"The Mutant Was: ","color":"gold"},{"selector":"@a[tag=mm_was_mutant]","color":"dark_green","bold":true}]
tellraw @a {"text":"The mutant killed their target, and the mutant won!","color":"dark_green"}
tellraw @a [{"text":"Murderers: ","color":"red"},{"selector":"@a[tag=mm_was_murderer]","color":"red"}]
execute at @a run playsound minecraft:entity.vindicator.celebrate master @a ~ ~ ~ 2 0.7

execute unless score DebugMode config matches 1 run scoreboard players add @a[tag=mm_was_mutant] WinsMutant 1
execute unless score DebugMode config matches 1 run scoreboard players add @a[tag=mm_was_mutant] WinsTotal 1

#If the jester is still alive when the mutant wins, show that they lost
execute if entity @a[team=jester] run tellraw @a {"text":"The Jester is still alive and lost the challenge!","color":"light_purple"}
execute if entity @a[team=jester] run tellraw @a [{"text":"The Jester was: ","color":"light_purple"},{"selector":"@a[tag=mm_was_jester]","color":"light_purple"}]