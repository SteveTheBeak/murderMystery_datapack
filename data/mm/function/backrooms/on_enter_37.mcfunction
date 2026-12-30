#BACKROOMS ENTER LEVEL 37 | entrant stays at the rift exit, everyone else
#alive is scattered into Level 37, spectators teleport to the entrant.
#Level 37 has no rifts, so OpenRift goes to -1 and progression ends here.
#Scatter excludes BOTH entrant tags so nobody mid-progression gets pulled back.

data modify storage mm:temp x set value 388
data modify storage mm:temp z set value -302
data modify storage mm:temp radius set value 25
data modify storage mm:temp maxheight set value -54
data modify storage mm:temp target set value "@a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37,tag=!door_clicked]"
execute if entity @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37,tag=!door_clicked] run function mm:game/spread_players with storage mm:temp

#Height-check the scattered players like immediate_start does: spreadplayers
#can drop someone below the floor, and check_player_height re-spreads them
#using the destination x/z/radius/maxheight still in mm:temp storage.
#Level is set first so its fallback tp uses this level, not the previous one.
scoreboard players set @a Level 37
scoreboard players set @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37,tag=!door_clicked] retries 0
execute as @a[gamemode=!spectator,tag=!mm_entered_1,tag=!mm_entered_37,tag=!door_clicked] run function mm:game/check_player_height

execute as @a[tag=mm_entered_37,limit=1] run tp @a[gamemode=spectator] @s

item replace entity @a armor.feet with leather_boots[minecraft:enchantments={"minecraft:depth_strider":3,"minecraft:binding_curse":1}] 1

#If there is no detective, bow must be on ground and needs to be moved
execute unless entity @a[team=detective] run data merge storage mm:temp {x:363,y:-42,z:-322}
#Clean old bows
kill @e[type=item_display,tag=mm_detective_pickup]
execute unless entity @a[team=detective] run function mm:death_manager/drop_detective_bow with storage mm:temp

function mm:backrooms/close_all
tag @a remove mm_entered_37
tag @a remove mm_entered_1