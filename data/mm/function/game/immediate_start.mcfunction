#IMMEDIATE START | PATH 3

scoreboard players set GameActive config 1

scoreboard players set #frenzyTimer temp 0

clear @a
kill @e[tag=dead_body]
kill @e[tag=mm_detective_pickup]
kill @e[tag=mm_decoy]
kill @e[type=arrow]

tag @a remove range_swordsman
tag @a remove range_archer

scoreboard players set #timer mm_music 0
stopsound @a record

#TIMER SETUP
execute run scoreboard players operation PvpTimer pvptimer = TimerLength config
execute run scoreboard players operation PvpTimer pvptimer *= Const1200 const

#Backrooms rift rotation reset | before spread + height check, so Level is reset to 0 first;
#otherwise check_player_height's fallback could send a player to the previous game's level centre
execute if score MapSelectIndex config matches 5 run function mm:backrooms/init_game

#To turn backrooms level 1 lights back on, forceload the chunks
execute if score MapSelectIndex config matches 5 run forceload add 209 -347 325 -264

#TELEPORT
execute store result storage mm:temp x int 1 run scoreboard players get MapCenterX config
execute store result storage mm:temp z int 1 run scoreboard players get MapCenterZ config
execute store result storage mm:temp radius int 1 run scoreboard players get MapRadius config
execute store result storage mm:temp maxheight int 1 run scoreboard players get MapMaxHeight config
execute run data modify storage mm:temp target set value "@a"

#Add effects for moon
execute as @a if score MapSelectIndex config matches 7 run attribute @s minecraft:gravity base set 0.04
execute as @a if score MapSelectIndex config matches 7 run attribute @s minecraft:air_drag_modifier base set 1.3

#SPREAD PLAYERS | PATH 3.1
execute run function mm:game/spread_players with storage mm:temp

#CHECK PLAYER HEIGHT | PATH 3.2
execute run execute as @a run function mm:game/check_player_height

execute run scoreboard players set GameActive config 0
execute as @e[type=text_display,tag=start_button_display,limit=1] run data merge entity @s {text:{text:"START GAME",color:"green",bold:true}}
execute run scoreboard players set Countdown timer -1

scoreboard players set @a retries 0

#IN GAME PROCEDURES | PATH 3.3
execute run function mm:game/in_game

#Tell murderers who the murderers (their teammates) are
execute run tellraw @a[team=murderer] [{"text":"Murderers: ","color":"red"},{"selector":"@a[tag=mm_was_murderer]","color":"red"}]

#Display extra info text
tellraw @a {"text":"[Click here for game info]","color":"green","bold":true,"click_event":{"action":"run_command","command":"/trigger GameInfo"},"hover_event":{"action":"show_text","value":{"text":"Map, time limit, murderers and roles","color":"gray"}}}

#Reset museum side quest
execute if score MapSelectIndex config matches 4 run fill -431 6 554 -436 10 554 minecraft:light_gray_stained_glass_pane

#Remove oats
kill @e[type=minecraft:item_frame,x=-398,y=3,z=403,dx=0,dy=0,dz=0]

#Set redstone block in skeld for innocent tester
setblock 143 -53 151 minecraft:redstone_block

#Stop loading pool table chunk
forceload remove 241 -1 202 27
