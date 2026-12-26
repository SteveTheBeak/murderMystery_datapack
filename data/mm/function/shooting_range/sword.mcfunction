clear @s *[minecraft:custom_data={mm_range_bow:1b}]
clear @s *[minecraft:custom_data={mm_range_arrow:1b}]
item replace entity @s hotbar.1 with minecraft:iron_sword[minecraft:unbreakable={},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647},minecraft:attribute_modifiers=[{id:"mm:zero_damage",type:"attack_damage",amount:0.01,operation:"add_value",slot:"mainhand"}],minecraft:custom_data={mm_range_throw:1b}]
tag @s add range_swordsman
tag @s remove range_archer
tag @s remove range_out