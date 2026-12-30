tag @e[type=snowball,tag=!mm_mutant_ball,distance=..4,sort=nearest,limit=1] add mm_mutant_ball
execute if entity @e[type=snowball,tag=mm_mutant_ball] run tag @a[tag=mm_grabbed] add mm_thrown

#Move the target off the carry stand and onto the snowball
execute as @a[tag=mm_thrown] run ride @s dismount
execute as @a[tag=mm_thrown] run ride @s mount @e[type=snowball,tag=mm_mutant_ball,limit=1]

#20 second cooldown in between throwing
execute if entity @a[tag=mm_thrown] run scoreboard players set @s MutantCooldown 400