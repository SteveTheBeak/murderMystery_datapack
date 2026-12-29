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
tag @a remove door_clicked
scoreboard players set @a Level 0

#Turn on level 1 lights
scoreboard players reset #backrooms_lights timer
schedule function mm:backrooms/reset_lights 40t

function mm:backrooms/close_all
execute store result score r0 rift run random value 200..2400
execute store result score r1 rift run random value 200..2400
execute store result score r2 rift run random value 200..2400
execute store result score r3 rift run random value 200..2400
execute store result score r4 rift run random value 200..2400
#Directly to lvel 37
execute store result score r5 rift run random value 3600..6000

scoreboard players set #backrooms mm_music 0