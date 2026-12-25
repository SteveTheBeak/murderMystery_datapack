#BACKROOMS TICK | only runs on backrooms while a game is running
#Walk rifts have no teleport event, so detect the entrant by proximity to the
#marker armor stand just past the doorway and tag them like the teleport
#rift command blocks do. Only the open rift is checked.

execute if score r0 rift matches 1 run fill 208 -56 -199 208 -54 -199 air
execute if score r1 rift matches 1 run fill 324 -56 -161 324 -54 -161 air
execute if score r2 rift matches 1 run fill 227 -55 -169 227 -54 -169 air
execute if score r3 rift matches 1 run fill 227 -56 -263 228 -54 -262 air
execute if score r4 rift matches 1 run fill 289 -56 -264 290 -54 -262 air
execute if score r5 rift matches 1 run fill 345 -56 -249 346 -54 -248 air
execute if score r6 rift matches 1 run fill 281 -56 -348 281 -54 -348 air
execute if score r7 rift matches 1 run fill 208 -56 -269 208 -54 -269 air
execute if score r8 rift matches 1 run fill 327 -56 -313 328 -54 -312 air
execute if score r9 rift matches 1 run fill 327 -56 -275 328 -54 -274 air
execute if score r10 rift matches 1 run fill 211 -51 -313 211 -51 -313 air

execute if score r0 rift matches 1.. run scoreboard players remove r0 rift 1
execute if score r1 rift matches 1.. run scoreboard players remove r1 rift 1
execute if score r2 rift matches 1.. run scoreboard players remove r2 rift 1
execute if score r3 rift matches 1.. run scoreboard players remove r3 rift 1
execute if score r4 rift matches 1.. run scoreboard players remove r4 rift 1
execute if score r5 rift matches 1.. run scoreboard players remove r5 rift 1
execute if score r6 rift matches 1.. run scoreboard players remove r6 rift 1
execute if score r7 rift matches 1.. run scoreboard players remove r7 rift 1
execute if score r8 rift matches 1.. run scoreboard players remove r8 rift 1
execute if score r9 rift matches 1.. run scoreboard players remove r9 rift 1
execute if score r10 rift matches 1.. run scoreboard players remove r10 rift 1

execute if score r3 rift matches 0 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_3,distance=..1.5] run tag @s add mm_entered_1
execute if score r4 rift matches 0 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_4,distance=..1.5] run tag @s add mm_entered_1
execute if score r5 rift matches 0 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_5,distance=..1.5] run tag @s add mm_entered_37
execute if score r8 rift matches 0 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_8,distance=..1.5] run tag @s add mm_entered_37
execute if score r9 rift matches 0 as @a[gamemode=!spectator] at @s if entity @e[type=armor_stand,tag=mm_walk_9,distance=..1.5] run tag @s add mm_entered_37

#Process entrances (teleport rifts tag via their chain command blocks)
execute if entity @a[tag=mm_entered_37] run function mm:backrooms/on_enter_37
execute if entity @a[tag=mm_entered_1] run function mm:backrooms/on_enter_1

execute if score #backrooms mm_music matches 1.. run scoreboard players remove #backrooms mm_music 1
execute unless score #backrooms mm_music matches 1.. as @a at @s run playsound mm:music.backrooms_backing record @s ~ ~ ~ 0.6
execute unless score #backrooms mm_music matches 1.. run scoreboard players set #backrooms mm_music 342