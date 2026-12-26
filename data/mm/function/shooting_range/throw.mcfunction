advancement revoke @s only mm:shooting_range/throw_detect
execute unless score @s RangeId matches 1.. run scoreboard players add #next RangeId 1
execute unless score @s RangeId matches 1.. run scoreboard players operation @s RangeId = #next RangeId
scoreboard players operation #id RangeId = @s RangeId
execute as @e[tag=range_sword] if score @s RangeId = #id RangeId run kill @s
execute store result storage mm:range yaw float 1 run data get entity @s Rotation[0]
execute store result storage mm:range pitch float 1 run data get entity @s Rotation[1]
execute at @s run function mm:shooting_range/spawn_sword with storage mm:range
scoreboard players operation @e[tag=range_new] RangeId = @s RangeId
tag @e[tag=range_new] remove range_new
clear @s *[minecraft:custom_data={mm_range_throw:1b}]
tag @s add range_out