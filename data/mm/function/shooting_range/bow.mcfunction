clear @s *[minecraft:custom_data={mm_range_throw:1b}]
item replace entity @s hotbar.7 with minecraft:bow[minecraft:enchantments={"minecraft:infinity":1},minecraft:unbreakable={},minecraft:custom_data={mm_range_bow:1b}]
item replace entity @s hotbar.8 with minecraft:arrow[minecraft:custom_data={mm_range_arrow:1b}]
tag @s add range_archer
tag @s remove range_swordsman
tag @s remove range_out