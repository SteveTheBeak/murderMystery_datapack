#Run as the victim of the mutant weapon, temporary damage by hitting, change to throwing
damage @s 1000 minecraft:generic
execute if entity @s[tag=mm_mutant_target] if score @s deaths matches 1.. if entity @a[team=mutant,tag=!mm_cured] run function mm:mutant/cure