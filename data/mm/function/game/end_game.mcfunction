#Update leaderboard
execute as @a at @s run function mm:stats/lb_player
function mm:stats/lb_render

gamemode adventure @a
tp @a -20.3 -61 26 90 0

effect clear @a

tag @a remove mm_was_murderer
tag @a remove mm_was_jester
scoreboard players set GameActive config 0
execute if score MapWasRandom config matches 1 run scoreboard players set MapSelectIndex config 9
execute if score MapWasRandom config matches 1 run function mm:lobby/apply_map_select_value

#Remove effects for moon
execute as @a run attribute @s minecraft:gravity base set 0.08
execute as @a run attribute @s minecraft:air_drag_modifier base set 1

#Museum side quest reset
#Replace glass panes in mammoth exhibit
execute run fill -431 6 554 -436 10 554 minecraft:light_gray_stained_glass_pane

#Remove oats
kill @e[type=minecraft:item_frame,x=-398,y=3,z=403,dx=0,dy=0,dz=0]

#If map was chosen randomly, set map select index back to the random value
execute if score MapWasRandom config matches 1 run scoreboard players set MapSelectIndex config 9

team empty murderer
team empty detective
team empty innocent
team empty jester
team empty mutant

clear @a
kill @e[tag=dead_body]
kill @e[tag=mm_detective_pickup]
kill @e[tag=mm_decoy]
kill @e[type=arrow]

kill @e[type=item_frame,tag=mm_gold_frame]
kill @e[type=item,tag=mm_gold]
tag @e[tag=gold_active] remove gold_active

kill @e[type=mannequin,tag=preset_smiler]
kill @e[type=zombie,tag=smilerAI]

tag @a remove mm_dead

tag @a remove mm_entered_1
tag @a remove mm_entered_37
tag @a remove door_clicked
tag @a remove has_smiler
function mm:backrooms/close_all

tag @a remove mm_compass_given
tag @a remove mm_spec_blocked
tag @a remove mshowera
tag @a remove mshower_spawned

tag @a remove mm_was_murderer
tag @a remove mm_was_detective
tag @a remove mm_was_innocent
tag @a remove mm_was_jester
tag @a remove mm_was_mutant

scoreboard players set @a EnforceTimer 0
scoreboard players set @a SpectatorEffects 0

scoreboard players set #sightTimer timer 0
bossbar set mm:mutant_compass visible false

#Remove forceload from backrooms level 1 lights
forceload remove 209 -347 325 -264

stopsound @a record
scoreboard players set #song mm_music 0
scoreboard players set #timer mm_music 2

#Kill all horses, mainly for palace map
kill @e[type=horse]

#Remove all items on the floor
kill @e[type=minecraft:item]