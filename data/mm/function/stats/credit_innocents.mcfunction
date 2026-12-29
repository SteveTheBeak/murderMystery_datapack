scoreboard players add @a[tag=mm_was_innocent] WinsInnocent 1
scoreboard players add @a[tag=mm_was_detective] WinsDetective 1
scoreboard players add @a[tag=mm_was_innocent] WinsTotal 1
scoreboard players add @a[tag=mm_was_detective] WinsTotal 1
scoreboard players add @a[tag=mm_cured] WinsMutant 1
scoreboard players add @a[tag=mm_cured] WinsTotal 1
execute if entity @a[tag=mm_cured] run tellraw @a [{"text":"The cured mutant was: ","color":"dark_green"},{"selector":"@a[tag=mm_cured]","color":"dark_green"}]