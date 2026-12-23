execute unless entity @a[tag=door0_clicked] as @e[type=interaction,tag=run_door_interaction0] if data entity @s interaction run scoreboard players set #door0 timer 221
execute unless entity @a[tag=door0_clicked] as @e[type=interaction,tag=run_door_interaction0] if data entity @s interaction on target run tag @s add door0_clicked
execute as @e[type=interaction,tag=run_door_interaction0] run data remove entity @s interaction

execute unless entity @a[tag=door1_clicked] as @e[type=interaction,tag=run_door_interaction1] if data entity @s interaction run scoreboard players set #door1 timer 221
execute unless entity @a[tag=door1_clicked] as @e[type=interaction,tag=run_door_interaction1] if data entity @s interaction on target run tag @s add door1_clicked
execute as @e[type=interaction,tag=run_door_interaction1] run data remove entity @s interaction

execute unless entity @a[tag=door37_clicked] as @e[type=interaction,tag=run_door_interaction37] if data entity @s interaction run scoreboard players set #door37 timer 221
execute unless entity @a[tag=door37_clicked] as @e[type=interaction,tag=run_door_interaction37] if data entity @s interaction on target run tag @s add door37_clicked
execute as @e[type=interaction,tag=run_door_interaction37] run data remove entity @s interaction