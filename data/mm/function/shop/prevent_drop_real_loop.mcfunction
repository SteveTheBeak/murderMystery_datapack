#Written out per item so the commands are only parsed on /reload. If you edit the item lists in load, update this file too.
#Nothing to do if no items are on the ground
execute unless entity @e[type=item,tag=!mm_dropchecked] run return 0

#mm_shop_invisibility_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_invisibility_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[0]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_invisibility_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_invisibility_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_invisibility_real:1b}}}}] run kill @s

#mm_shop_speed_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_speed_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[1]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_speed_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_speed_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_speed_real:1b}}}}] run kill @s

#mm_shop_bow_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_bow_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[2]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_bow_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_bow_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_bow_real:1b}}}}] run kill @s

#mm_shop_extralife_display
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_display:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[3]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_display:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_display:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_display:1b}}}}] run kill @s

#mm_shop_extralife_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[4]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_real:1b}}}}] run kill @s

#mm_shop_detective_glow_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_detective_glow_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[5]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_detective_glow_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_detective_glow_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_detective_glow_real:1b}}}}] run kill @s

#mm_shop_freeze_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_freeze_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[6]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_freeze_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_freeze_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_freeze_real:1b}}}}] run kill @s

#mm_shop_darkness_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_darkness_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[7]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_darkness_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_darkness_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_darkness_real:1b}}}}] run kill @s

#mm_shop_murderer_deceive_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_murderer_deceive_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[8]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_murderer_deceive_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_murderer_deceive_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_murderer_deceive_real:1b}}}}] run kill @s

#mm_shop_rocket_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_rocket_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[9]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_rocket_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_rocket_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_rocket_real:1b}}}}] run kill @s

#mm_oneshot_arrow
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[10]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}}] run kill @s

#mm_shop_killsound_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_killsound_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[11]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_killsound_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_killsound_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_killsound_real:1b}}}}] run kill @s

#mm_shop_swap_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_swap_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[12]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_swap_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_swap_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_swap_real:1b}}}}] run kill @s

#mm_shop_frenzy_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_frenzy_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[13]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_frenzy_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_frenzy_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_frenzy_real:1b}}}}] run kill @s

#mm_shop_smell_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_smell_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[14]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_smell_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_smell_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_smell_real:1b}}}}] run kill @s

#mm_shop_hear_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_hear_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[15]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_hear_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_hear_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_hear_real:1b}}}}] run kill @s

#mm_shop_sight_real
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_sight_real:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[16]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_sight_real:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_sight_real:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_sight_real:1b}}}}] run kill @s

#mm_parkour_reset
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_reset:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[17]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_reset:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_reset:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_reset:1b}}}}] run kill @s

#mm_parkour_restart
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_restart:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[18]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_restart:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_restart:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_restart:1b}}}}] run kill @s

#mm_range_throw
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_throw:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[19]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_throw:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_throw:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_throw:1b}}}}] run kill @s

#mm_range_bow
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_bow:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[20]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_bow:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_bow:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_bow:1b}}}}] run kill @s

#mm_range_arrow
execute if entity @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_arrow:1b}}}}] run data modify storage mm:temp4 {} merge from storage mm:shop realItems[21]
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_arrow:1b}}}}] run data modify storage mm:temp4 Thrower set from entity @s Thrower
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_arrow:1b}}}}] run function mm:shop/prevent_drop_real_give with storage mm:temp4
execute as @e[type=item,tag=!mm_dropchecked,nbt={Item:{components:{"minecraft:custom_data":{mm_range_arrow:1b}}}}] run kill @s
#Every item only needs checking once
tag @e[type=item] add mm_dropchecked