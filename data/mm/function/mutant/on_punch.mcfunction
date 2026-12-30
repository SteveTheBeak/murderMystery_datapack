advancement revoke @s only mm:mutant/punch

#Only an empty-handed mutant
execute unless entity @s[team=mutant] run return 0
execute if items entity @s weapon.mainhand * run return 0
execute if entity @a[tag=mm_grabbed] run return 0

execute if score @s MutantCooldown matches 1.. run return 0

#Tag the player who was just punched
tag @s add mm_attacker
execute at @s as @a[distance=..6,tag=!mm_attacker,gamemode=!spectator] store result score @s HurtCheck run data get entity @s HurtTime
execute at @s as @a[distance=..6,tag=!mm_attacker,scores={HurtCheck=1..},sort=nearest,limit=1] run tag @s add mm_grabbed
scoreboard players reset @a HurtCheck
tag @s remove mm_attacker

execute if entity @a[tag=mm_grabbed] at @s run function mm:mutant/grab