tellraw @a[team=mutant] {"text":"You killed the wrong player!","color":"red"}
damage @a[team=mutant,limit=1] 1000 minecraft:generic

execute as @a[team=mutant] if score @s deaths matches 1.. run tag @s add mm_mutant_wrong