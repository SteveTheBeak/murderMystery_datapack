#BACKROOMS ENTER LEVEL 1 | entrant stays at the rift exit, everyone else
#alive is scattered into Level 1, spectators teleport to the entrant.
#Scatter excludes BOTH entrant tags so nobody mid-progression gets pulled back.

data modify storage mm:temp x set value 252
data modify storage mm:temp z set value -312
data modify storage mm:temp radius set value 25
data modify storage mm:temp maxheight set value -54
data modify storage mm:temp target set value "@a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37]"
execute if entity @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37] run function mm:spread_players with storage mm:temp

#Height-check the scattered players like immediate_start does: spreadplayers
#can drop someone below the floor, and check_player_height re-spreads them
#using the destination x/z/radius/maxheight still in mm:temp storage.
#Level is set first so its fallback tp uses this level, not the previous one.
scoreboard players set @a Level 1
scoreboard players set @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37] retries 0
execute as @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37] run function mm:check_player_height

execute as @a[tag=mm_entered_1,limit=1] run tp @a[gamemode=spectator] @s

#Close the used rift doorway behind them
execute if score OpenRift config matches 0 run fill 208 -56 -199 208 -54 -199 minecraft:stripped_bamboo_block
execute if score OpenRift config matches 1 run fill 324 -56 -161 324 -54 -161 minecraft:stripped_bamboo_block
execute if score OpenRift config matches 2 run fill 227 -55 -169 227 -54 -169 minecraft:stripped_bamboo_block
execute if score OpenRift config matches 3 run fill 227 -56 -262 228 -54 -262 minecraft:stripped_bamboo_block
execute if score OpenRift config matches 3 run fill 227 -56 -263 228 -54 -263 minecraft:white_concrete
execute if score OpenRift config matches 4 run fill 289 -56 -262 290 -54 -262 minecraft:stripped_bamboo_block
execute if score OpenRift config matches 4 run fill 289 -56 -263 290 -54 -264 minecraft:white_concrete

#Roll the open rift for Level 1 and open its doorway
execute store result score OpenRift config run random value 6..10
execute if score OpenRift config matches 6 run fill 281 -56 -348 281 -54 -348 minecraft:air
execute if score OpenRift config matches 7 run fill 208 -56 -269 208 -54 -269 minecraft:air
execute if score OpenRift config matches 8 run fill 327 -56 -313 327 -54 -312 minecraft:air
execute if score OpenRift config matches 8 run fill 328 -56 -313 328 -54 -312 minecraft:air
execute if score OpenRift config matches 9 run fill 327 -56 -275 327 -54 -274 minecraft:air
execute if score OpenRift config matches 9 run fill 328 -56 -275 328 -54 -274 minecraft:air

tag @a remove mm_entered_1