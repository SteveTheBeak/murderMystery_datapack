#CANCEL GAME | PATH 1.4.2

scoreboard players set GameActive config 0
execute if score MapWasRandom config matches 1 run scoreboard players set MapSelectIndex config 9
execute if score MapWasRandom config matches 1 run function mm:lobby/apply_map_select_value

scoreboard players set Countdown timer -1
scoreboard players set PvpTimer pvptimer -1

function mm:backrooms/close_all
tag @a remove mm_entered_1
tag @a remove mm_entered_37
team empty murderer
team empty detective
team empty innocent
team empty jester
team empty mutant
title @a clear
tellraw @a {"text":"Game cancelled.","color":"gray","italic":true}

kill @e[tag=dead_body]
kill @e[tag=mm_detective_pickup]
kill @e[tag=mm_decoy]
kill @e[type=item_frame,tag=mm_gold_frame]
kill @e[type=item,tag=mm_gold]
tag @e[tag=gold_active] remove gold_active

kill @e[type=mannequin,tag=preset_smiler]
kill @e[type=zombie,tag=smilerAI]
tag @a remove has_smiler

#Remove forceload from backrooms level 1 lights
forceload remove 209 -347 325 -264

stopsound @a record
scoreboard players set #song mm_music 0
scoreboard players set #timer mm_music 2

execute as @e[type=text_display,tag=start_button_display,limit=1] run data merge entity @s {text:{text:"START GAME",color:"green",bold:true}}