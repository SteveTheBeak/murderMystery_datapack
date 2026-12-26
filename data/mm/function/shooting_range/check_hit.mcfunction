execute as @e[type=mannequin,tag=range_target,distance=..2.5] at @s positioned ~-0.6 ~-0.6 ~-0.6 if entity @e[type=interaction,tag=range_hitbox,dx=1.2,dy=2.4,dz=1.2] run tag @s add range_hit
execute if entity @e[tag=range_hit,distance=..4] run tag @s add range_done
execute as @e[tag=range_hit] run damage @s 1000 minecraft:generic
tag @e[tag=range_hit] remove range_hit
execute unless block ~ ~ ~ #minecraft:replaceable run tag @s add range_done
execute if score @s flight_time matches 100.. run tag @s add range_done
execute if entity @s[tag=range_done] run function mm:shooting_range/return