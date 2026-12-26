tp @s -44.0 -54 42.5 -180 0
tag @s remove in_parkour

clear @s *[minecraft:custom_data={mm_parkour_reset:1b}]
clear @s *[minecraft:custom_data={mm_parkour_restart:1b}]
scoreboard players set @s ParkourCP 0