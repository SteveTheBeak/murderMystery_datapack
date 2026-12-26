tp @s 176 -52 -1256 39 0
tag @s add in_parkour

scoreboard players set @s ParkourCP 0
item replace entity @s hotbar.3 with minecraft:paper[minecraft:custom_data={mm_parkour_reset:1b},minecraft:custom_name={"text":"Back to Checkpoint","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
item replace entity @s hotbar.5 with minecraft:paper[minecraft:custom_data={mm_parkour_restart:1b},minecraft:item_model="minecraft:red_bed",minecraft:custom_name={"text":"Back to Start","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]