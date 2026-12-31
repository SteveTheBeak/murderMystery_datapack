execute as @a[team=mutant,scores={MutantThrow=1..}] at @s run function mm:mutant/throw
scoreboard players reset @a MutantThrow

#Still held: follow the mutant and keep the snowball in slot 1
execute unless entity @a[tag=mm_thrown] at @a[team=mutant,limit=1] run tp @e[type=armor_stand,tag=mm_carry] ~ ~2 ~
execute unless entity @a[tag=mm_thrown] as @a[team=mutant] unless items entity @s hotbar.0 minecraft:snowball[minecraft:custom_data={mm_mutant_ball:1b}] unless items entity @s hotbar.4 minecraft:snowball[minecraft:custom_data={mm_mutant_ball:1b}] run function mm:mutant/give_ball

execute unless entity @a[tag=mm_thrown] as @a[tag=mm_grabbed] run ride @s mount @e[type=armor_stand,tag=mm_carry,limit=1]
execute as @a[tag=mm_thrown] run ride @s mount @e[type=snowball,tag=mm_mutant_ball,limit=1]

execute unless entity @e[type=snowball,tag=mm_mutant_ball] as @a[tag=mm_thrown] run function mm:mutant/kill

#Snowball has landed
execute if entity @a[tag=mm_thrown] unless entity @e[type=snowball,tag=mm_mutant_ball] run function mm:mutant/drop

#Put the player down if not thrown within 5 seconds
execute unless entity @a[tag=mm_thrown] run scoreboard players remove #mutant MutantHold 1
execute unless entity @a[tag=mm_thrown] if score #mutant MutantHold matches ..0 run function mm:mutant/drop