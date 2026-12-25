execute unless entity @a[tag=door_clicked] as @e[type=interaction,tag=run_door_interaction0] if data entity @s interaction run scoreboard players set #door0 timer 221
execute unless entity @a[tag=door_clicked] as @e[type=interaction,tag=run_door_interaction0] if data entity @s interaction on target run tag @s add door_clicked
execute as @e[type=interaction,tag=run_door_interaction0] run data remove entity @s interaction


execute unless entity @a[tag=door_clicked] as @e[type=interaction,tag=run_door_interaction1] if data entity @s interaction run scoreboard players set #door1 timer 221
execute unless entity @a[tag=door_clicked] as @e[type=interaction,tag=run_door_interaction1] if data entity @s interaction on target run tag @s add door_clicked
execute as @e[type=interaction,tag=run_door_interaction1] run data remove entity @s interaction

execute unless entity @a[tag=door_clicked] as @e[type=interaction,tag=run_door_interaction37] if data entity @s interaction run scoreboard players set #door37 timer 221
execute unless entity @a[tag=door_clicked] as @e[type=interaction,tag=run_door_interaction37] if data entity @s interaction on target run tag @s add door_clicked
execute as @e[type=interaction,tag=run_door_interaction37] run data remove entity @s interaction

execute if score #door0 timer matches 221 at @e[type=interaction,tag=run_door_interaction0,limit=1] run playsound mm:music.backrooms_door block @a ~ ~ ~ 1 1
execute if score #door1 timer matches 221 at @e[type=interaction,tag=run_door_interaction1,limit=1] run playsound mm:music.backrooms_door block @a ~ ~ ~ 1 1
execute if score #door37 timer matches 221 at @e[type=interaction,tag=run_door_interaction37,limit=1] run playsound mm:music.backrooms_door block @a ~ ~ ~ 1 1