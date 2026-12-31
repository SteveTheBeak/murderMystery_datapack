#Run as the victim of the mutant weapon
damage @s 1000 minecraft:generic
execute unless score @s deaths matches 1.. run return 0

#Wrong kill: the mutant may only kill their target
execute if entity @a[team=mutant] unless entity @s[tag=mm_mutant_target] run function mm:mutant/wrong_kill

#Right kill: mark the mutant as the winner, and the victim so on_death ends the game
execute if entity @s[tag=mm_mutant_target] if entity @a[team=mutant] run tag @s add mm_mutant_victim
execute if entity @s[tag=mm_mutant_target] run tag @a[team=mutant] add mm_mutant_won