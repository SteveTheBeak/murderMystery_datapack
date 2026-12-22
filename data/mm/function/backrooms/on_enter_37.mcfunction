#BACKROOMS ENTER LEVEL 37 | entrant stays at the rift exit, everyone else
#alive is scattered into Level 37, spectators teleport to the entrant.
#Level 37 has no rifts, so OpenRift goes to -1 and progression ends here.
#Scatter excludes BOTH entrant tags so nobody mid-progression gets pulled back.

data modify storage mm:temp x set value 388
data modify storage mm:temp z set value -302
data modify storage mm:temp radius set value 25
data modify storage mm:temp maxheight set value -54
data modify storage mm:temp target set value "@a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37]"
execute if entity @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37] run function mm:spread_players with storage mm:temp

#Height-check the scattered players like immediate_start does: spreadplayers
#can drop someone below the floor, and check_player_height re-spreads them
#using the destination x/z/radius/maxheight still in mm:temp storage.
#Level is set first so its fallback tp uses this level, not the previous one.
scoreboard players set @a Level 37
scoreboard players set @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37] retries 0
execute as @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37] run function mm:check_player_height

execute as @a[tag=mm_entered_37,limit=1] run tp @a[gamemode=spectator] @s

#Close the used rift doorway behind them
execute if score OpenRift config matches 5 run fill 345 -56 -249 345 -54 -248 minecraft:stripped_bamboo_block
execute if score OpenRift config matches 5 run fill 346 -56 -249 346 -54 -248 minecraft:quartz_bricks
execute if score OpenRift config matches 6 run fill 281 -56 -348 281 -54 -348 minecraft:white_concrete
execute if score OpenRift config matches 7 run fill 208 -56 -269 208 -54 -269 minecraft:white_concrete
execute if score OpenRift config matches 8 run fill 327 -56 -313 327 -54 -312 minecraft:white_concrete
execute if score OpenRift config matches 8 run fill 328 -56 -313 328 -54 -312 minecraft:quartz_bricks
execute if score OpenRift config matches 9 run fill 327 -56 -275 327 -54 -274 minecraft:white_concrete
execute if score OpenRift config matches 9 run fill 328 -56 -275 328 -54 -274 minecraft:quartz_bricks

scoreboard players set OpenRift config -1
tag @a remove mm_entered_37