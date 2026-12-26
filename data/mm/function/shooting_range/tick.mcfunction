execute as @e[tag=range_sword] at @s run tp @s ^ ^ ^0.8
scoreboard players add @e[tag=range_sword] flight_time 1
execute as @e[type=item_display,tag=range_blade] run scoreboard players add @s spinstep 1
execute as @e[type=item_display,tag=range_blade] run scoreboard players operation @s spinstep %= Const8 const
execute as @e[type=item_display,tag=range_blade] run function mm:throw_sword/spin_lookup
execute as @e[type=interaction,tag=range_hitbox] at @s run function mm:shooting_range/check_hit