#Let every frenzy arrow kill (apply_arrow_kill sets this to 60 after each hit)
scoreboard players set @s BowCooldown -1

#Marker at the eyes, arrow 1 block ahead along the look direction
execute at @s anchored eyes positioned ^ ^ ^ run summon marker ~ ~ ~ {Tags:["mm_fz_eye"]}
execute at @s anchored eyes positioned ^ ^ ^1 run summon arrow ~ ~ ~ {Tags:["mm_fz_new"],pickup:0b,item:{id:"minecraft:arrow",count:1,components:{"minecraft:custom_data":{mm_arrow:1b}}}}

#Positions x1000
execute store result score #ex temp run data get entity @e[type=marker,tag=mm_fz_eye,limit=1] Pos[0] 1000
execute store result score #ey temp run data get entity @e[type=marker,tag=mm_fz_eye,limit=1] Pos[1] 1000
execute store result score #ez temp run data get entity @e[type=marker,tag=mm_fz_eye,limit=1] Pos[2] 1000
execute store result score #ax temp run data get entity @e[type=arrow,tag=mm_fz_new,limit=1] Pos[0] 1000
execute store result score #ay temp run data get entity @e[type=arrow,tag=mm_fz_new,limit=1] Pos[1] 1000
execute store result score #az temp run data get entity @e[type=arrow,tag=mm_fz_new,limit=1] Pos[2] 1000

#Arrow minus eye = look direction (a unit vector x1000)
scoreboard players operation #ax temp -= #ex temp
scoreboard players operation #ay temp -= #ey temp
scoreboard players operation #az temp -= #ez temp

#Scale 0.003 turns the x1000 unit vector into speed 3.0
execute store result entity @e[type=arrow,tag=mm_fz_new,limit=1] Motion[0] double 0.003 run scoreboard players get #ax temp
execute store result entity @e[type=arrow,tag=mm_fz_new,limit=1] Motion[1] double 0.003 run scoreboard players get #ay temp
execute store result entity @e[type=arrow,tag=mm_fz_new,limit=1] Motion[2] double 0.003 run scoreboard players get #az temp

#Make the detective the shooter, then clean up
data modify entity @e[type=arrow,tag=mm_fz_new,limit=1] Owner set from entity @s UUID
execute store result entity @e[type=arrow,tag=mm_fz_new,limit=1] Rotation[0] float -0.01 run data get entity @s Rotation[0] 100
execute store result entity @e[type=arrow,tag=mm_fz_new,limit=1] Rotation[1] float -0.01 run data get entity @s Rotation[1] 100
tag @e[type=arrow,tag=mm_fz_new] remove mm_fz_new
kill @e[type=marker,tag=mm_fz_eye]