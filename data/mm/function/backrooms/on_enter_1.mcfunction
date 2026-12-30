#BACKROOMS ENTER LEVEL 1 | entrant stays at the rift exit, everyone else
#alive is scattered into Level 1, spectators teleport to the entrant.
#Scatter excludes BOTH entrant tags so nobody mid-progression gets pulled back.

data modify storage mm:temp x set value 252
data modify storage mm:temp z set value -312
data modify storage mm:temp radius set value 25
data modify storage mm:temp maxheight set value -54
data modify storage mm:temp target set value "@a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37,tag=!door_clicked]"
execute if entity @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37,tag=!door_clicked] run function mm:game/spread_players with storage mm:temp

#Height-check the scattered players like immediate_start does: spreadplayers
#can drop someone below the floor, and check_player_height re-spreads them
#using the destination x/z/radius/maxheight still in mm:temp storage.
#Level is set first so its fallback tp uses this level, not the previous one.
scoreboard players set @a Level 1
scoreboard players set @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37,tag=!door_clicked] retries 0
execute as @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37,tag=!door_clicked] run function mm:game/check_player_height

#Start the timer for changing light level
scoreboard players set #backrooms_lights timer 3600

execute as @a[tag=mm_entered_1,limit=1] run tp @a[gamemode=spectator] @s

#If there is no detective, bow must be on ground and needs to be moved
execute unless entity @a[team=detective] run data merge storage mm:temp {x:245,y:-50,z:-297}
#Clean old bows
kill @e[type=item_display,tag=mm_detective_pickup]
execute unless entity @a[team=detective] run function mm:death_manager/drop_detective_bow with storage mm:temp

function mm:backrooms/close_all
execute store result score r6 rift run random value 2100..2400
execute store result score r7 rift run random value 2100..2400
execute store result score r8 rift run random value 2100..2400
execute store result score r9 rift run random value 2100..2400
execute store result score r10 rift run random value 2100..2400

tag @a remove mm_entered_1