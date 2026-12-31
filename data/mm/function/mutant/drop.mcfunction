execute if entity @e[type=armor_stand,tag=mm_carry] unless entity @a[tag=mm_thrown] run scoreboard players set @a[team=mutant] MutantCooldown 400

execute as @a[tag=mm_grabbed] run ride @s dismount
kill @e[type=armor_stand,tag=mm_carry]
tag @a remove mm_grabbed

clear @a minecraft:snowball[minecraft:custom_data={mm_mutant_ball:1b}]
kill @e[type=snowball,tag=mm_mutant_ball]
tag @a remove mm_thrown