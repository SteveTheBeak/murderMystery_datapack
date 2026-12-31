#Written out per item so the commands are only parsed on /reload. If you edit the item lists in load, update this file too.

#minecraft:gold_ingot slot 0
execute if items entity @s player.cursor minecraft:gold_ingot[minecraft:custom_data={mm_shop_gold:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:gold_ingot[minecraft:custom_data={mm_shop_gold:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/shop_menu
execute if score @s ShopCalc matches 2.. run clear @s minecraft:gold_ingot[minecraft:custom_data={mm_shop_gold:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/shop_menu
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:9b,components:{"minecraft:custom_data":{mm_shop_gold:1b}}}]}] run clear @s minecraft:gold_ingot[minecraft:custom_data={mm_shop_gold:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:9b,components:{"minecraft:custom_data":{mm_shop_gold:1b}}}]}] run function mm:shop/shop_menu

#minecraft:potion slot 11
execute if items entity @s player.cursor minecraft:potion[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:potion[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:potion[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:potion[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:potion slot 12
execute if items entity @s player.cursor minecraft:potion[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:potion[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:potion[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:21b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:potion[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:21b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:bow slot 14
execute if items entity @s player.cursor minecraft:bow[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:bow[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:bow[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:bow[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:totem_of_undying slot 15
execute if items entity @s player.cursor minecraft:totem_of_undying[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:totem_of_undying[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:totem_of_undying[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:24b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:totem_of_undying[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:24b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:spyglass slot 11
execute if items entity @s player.cursor minecraft:spyglass[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:spyglass[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:spyglass[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:spyglass[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:ice slot 14
execute if items entity @s player.cursor minecraft:ice[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:ice[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:ice[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:ice[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:sculk slot 11
execute if items entity @s player.cursor minecraft:sculk[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:sculk[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:sculk[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:sculk[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:player_head slot 14
execute if items entity @s player.cursor minecraft:player_head[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:player_head[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:player_head[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:player_head[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:crossbow slot 15
execute if items entity @s player.cursor minecraft:crossbow[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:crossbow[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:crossbow[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:24b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:crossbow[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:24b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:bone slot 11
execute if items entity @s player.cursor minecraft:bone[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:bone[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:bone[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:bone[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:stick slot 14
execute if items entity @s player.cursor minecraft:stick[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:stick[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:stick[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:stick[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:arrow slot 15
execute if items entity @s player.cursor minecraft:arrow[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:arrow[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:arrow[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:24b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:arrow[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:24b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:rabbit_foot slot 11
execute if items entity @s player.cursor minecraft:rabbit_foot[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:rabbit_foot[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:rabbit_foot[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:rabbit_foot[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:20b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:sculk_sensor slot 14
execute if items entity @s player.cursor minecraft:sculk_sensor[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:sculk_sensor[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:sculk_sensor[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:sculk_sensor[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:23b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items

#minecraft:ender_eye slot 15
execute if items entity @s player.cursor minecraft:ender_eye[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air
execute store result score @s ShopCalc run clear @s minecraft:ender_eye[minecraft:custom_data={mm_shop_item:1b}] 0
execute if score @s ShopCalc matches 0 run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 2.. run clear @s minecraft:ender_eye[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 2.. run function mm:shop/give_shop_items
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:24b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run clear @s minecraft:ender_eye[minecraft:custom_data={mm_shop_item:1b}]
execute if score @s ShopCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:24b,components:{"minecraft:custom_data":{mm_shop_item:1b}}}]}] run function mm:shop/give_shop_items