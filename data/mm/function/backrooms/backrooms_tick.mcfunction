#BACKROOMS TICK | only runs on backrooms while a game is running
#Walk rifts have no teleport event, so detect the entrant by proximity to the
#marker armor stand just past the doorway and tag them like the teleport
#rift command blocks do. Only the open rift is checked.

execute if score OpenRift config matches 3 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_3,distance=..1.5] run tag @s add mm_entered_1
execute if score OpenRift config matches 4 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_4,distance=..1.5] run tag @s add mm_entered_1
execute if score OpenRift config matches 5 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_5,distance=..1.5] run tag @s add mm_entered_37
execute if score OpenRift config matches 8 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_8,distance=..1.5] run tag @s add mm_entered_37
execute if score OpenRift config matches 9 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_9,distance=..1.5] run tag @s add mm_entered_37

#Process entrants (teleport rifts tag via their chain command blocks)
execute if entity @a[tag=mm_entered_37] run function mm:backrooms/on_enter_37
execute if entity @a[tag=mm_entered_1] run function mm:backrooms/on_enter_1