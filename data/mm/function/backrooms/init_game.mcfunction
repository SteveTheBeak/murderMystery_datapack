#BACKROOMS INIT | called from immediate_start when backrooms is selected
#Everyone starts in Level 0. Close all 10 rift doorways, roll one open rift
#among Level 0's 6 exits, open that doorway.
#
#Rift ids:
# 0,1,2 = Level 0 -> 1 teleport (tags 1_p1, 2_p1, 3_p1)
# 3,4   = Level 0 -> 1 walk-through (markers mm_walk_3, mm_walk_4)
# 5     = Level 0 -> 37 walk-through (marker mm_walk_5)
# 6,7   = Level 1 -> 37 teleport (tags 4_p1, 5_p1)
# 8,9   = Level 1 -> 37 walk-through (markers mm_walk_8, mm_walk_9)
# 10    = Level 1 -> 37 look-at-the-quartz-patch teleport (command-block gated on OpenRift=10, no doorway fill)

tag @a remove mm_entered_1
tag @a remove mm_entered_37
scoreboard players set @a Level 0

#Close all rift doorways
#Rift 0 doorway
fill 208 -56 -199 208 -54 -199 minecraft:stripped_bamboo_block
#Rift 1 doorway
fill 324 -56 -161 324 -54 -161 minecraft:stripped_bamboo_block
#Rift 2 doorway
fill 227 -55 -169 227 -54 -169 minecraft:stripped_bamboo_block
#Rift 3 doorway
fill 227 -56 -262 228 -54 -262 minecraft:stripped_bamboo_block
fill 227 -56 -263 228 -54 -263 minecraft:white_concrete
#Rift 4 doorway
fill 289 -56 -262 290 -54 -262 minecraft:stripped_bamboo_block
fill 289 -56 -263 290 -54 -264 minecraft:white_concrete
#Rift 5 doorway
fill 345 -56 -249 345 -54 -248 minecraft:stripped_bamboo_block
fill 346 -56 -249 346 -54 -248 minecraft:quartz_bricks
#Rift 6 doorway
fill 281 -56 -348 281 -54 -348 minecraft:white_concrete
#Rift 7 doorway
fill 208 -56 -269 208 -54 -269 minecraft:white_concrete
#Rift 8 doorway
fill 327 -56 -313 327 -54 -312 minecraft:white_concrete
fill 328 -56 -313 328 -54 -312 minecraft:quartz_bricks
#Rift 9 doorway
fill 327 -56 -275 327 -54 -274 minecraft:white_concrete
fill 328 -56 -275 328 -54 -274 minecraft:quartz_bricks

#Roll the open rift for Level 0 and open its doorway
execute store result score OpenRift config run random value 0..5
execute if score OpenRift config matches 0 run fill 208 -56 -199 208 -54 -199 minecraft:air
execute if score OpenRift config matches 1 run fill 324 -56 -161 324 -54 -161 minecraft:air
execute if score OpenRift config matches 2 run fill 227 -55 -169 227 -54 -169 minecraft:air
execute if score OpenRift config matches 3 run fill 227 -56 -262 228 -54 -262 minecraft:air
execute if score OpenRift config matches 3 run fill 227 -56 -263 228 -54 -263 minecraft:air
execute if score OpenRift config matches 4 run fill 289 -56 -262 290 -54 -262 minecraft:air
execute if score OpenRift config matches 4 run fill 289 -56 -263 290 -54 -264 minecraft:air
execute if score OpenRift config matches 5 run fill 345 -56 -249 345 -54 -248 minecraft:air
execute if score OpenRift config matches 5 run fill 346 -56 -249 346 -54 -248 minecraft:air