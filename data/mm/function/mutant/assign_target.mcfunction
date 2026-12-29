#Pick a new target role for the mutant
tag @a remove mm_mutant_target
tag @r[team=!innocent,team=!mutant,team=!] add mm_mutant_target
#If target is a murderer, extend the tag to all other murderers
execute if entity @a[tag=mm_mutant_target,team=murderer] run tag @a[team=murderer] add mm_mutant_target
execute if entity @a[tag=mm_mutant_target,team=murderer] run tellraw @a[team=mutant] {"text":"Your target: a murderer. Kill them to be cured.","color":"dark_green"}
execute if entity @a[tag=mm_mutant_target,team=detective] run tellraw @a[team=mutant] {"text":"Your target: the detective. Kill them to be cured.","color":"dark_green"}
execute if entity @a[tag=mm_mutant_target,team=jester] run tellraw @a[team=mutant] {"text":"Your target: the jester. Kill them to be cured.","color":"dark_green"}