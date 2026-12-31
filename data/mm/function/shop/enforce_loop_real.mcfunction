#Written out per item so the commands are only parsed on /reload. If you edit the item lists in load, update this file too.

#mm_shop_invisibility_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:potion[minecraft:custom_data={mm_shop_invisibility_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:potion[minecraft:custom_data={mm_shop_invisibility_real:1b},minecraft:potion_contents={custom_effects:[{id:"minecraft:invisibility",amplifier:0,duration:200,ambient:false,show_particles:false,show_icon:true}]},minecraft:custom_name={"text":"Invisibility","color":"aqua","italic":false},!minecraft:use_remainder]
execute store result score @s TempCalc run clear @s minecraft:potion[minecraft:custom_data={mm_shop_invisibility_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:potion[minecraft:custom_data={mm_shop_invisibility_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:potion[minecraft:custom_data={mm_shop_invisibility_real:1b},minecraft:potion_contents={custom_effects:[{id:"minecraft:invisibility",amplifier:0,duration:200,ambient:false,show_particles:false,show_icon:true}]},minecraft:custom_name={"text":"Invisibility","color":"aqua","italic":false},!minecraft:use_remainder]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_invisibility_real:1b}}}]}] run clear @s minecraft:potion[minecraft:custom_data={mm_shop_invisibility_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_invisibility_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:potion[minecraft:custom_data={mm_shop_invisibility_real:1b},minecraft:potion_contents={custom_effects:[{id:"minecraft:invisibility",amplifier:0,duration:200,ambient:false,show_particles:false,show_icon:true}]},minecraft:custom_name={"text":"Invisibility","color":"aqua","italic":false},!minecraft:use_remainder]

#mm_shop_speed_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:potion[minecraft:custom_data={mm_shop_speed_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:potion[minecraft:custom_data={mm_shop_speed_real:1b},minecraft:potion_contents={custom_effects:[{id:"minecraft:speed",amplifier:2,duration:160,ambient:false,show_particles:false,show_icon:true}]},minecraft:consumable={consume_seconds:0.1,animation:"drink",sound:"entity.generic.drink"},minecraft:custom_name={"text":"Speed","color":"aqua","italic":false},!minecraft:use_remainder]
execute store result score @s TempCalc run clear @s minecraft:potion[minecraft:custom_data={mm_shop_speed_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:potion[minecraft:custom_data={mm_shop_speed_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:potion[minecraft:custom_data={mm_shop_speed_real:1b},minecraft:potion_contents={custom_effects:[{id:"minecraft:speed",amplifier:2,duration:160,ambient:false,show_particles:false,show_icon:true}]},minecraft:consumable={consume_seconds:0.1,animation:"drink",sound:"entity.generic.drink"},minecraft:custom_name={"text":"Speed","color":"aqua","italic":false},!minecraft:use_remainder]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_speed_real:1b}}}]}] run clear @s minecraft:potion[minecraft:custom_data={mm_shop_speed_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_speed_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:potion[minecraft:custom_data={mm_shop_speed_real:1b},minecraft:potion_contents={custom_effects:[{id:"minecraft:speed",amplifier:2,duration:160,ambient:false,show_particles:false,show_icon:true}]},minecraft:consumable={consume_seconds:0.1,animation:"drink",sound:"entity.generic.drink"},minecraft:custom_name={"text":"Speed","color":"aqua","italic":false},!minecraft:use_remainder]

#mm_shop_bow_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:bow[minecraft:custom_data={mm_shop_bow_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:bow[minecraft:custom_data={mm_shop_bow_real:1b},minecraft:custom_name={"text":"One-Shot Bow","color":"aqua","italic":false}]
execute store result score @s TempCalc run clear @s minecraft:bow[minecraft:custom_data={mm_shop_bow_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:bow[minecraft:custom_data={mm_shop_bow_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:bow[minecraft:custom_data={mm_shop_bow_real:1b},minecraft:custom_name={"text":"One-Shot Bow","color":"aqua","italic":false}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_bow_real:1b}}}]}] run clear @s minecraft:bow[minecraft:custom_data={mm_shop_bow_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_bow_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:bow[minecraft:custom_data={mm_shop_bow_real:1b},minecraft:custom_name={"text":"One-Shot Bow","color":"aqua","italic":false}]

#mm_shop_extralife_display
execute store success score @s TempCalc if items entity @s player.cursor minecraft:heart_of_the_sea[minecraft:custom_data={mm_shop_extralife_display:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:heart_of_the_sea[minecraft:custom_data={mm_shop_extralife_display:1b},minecraft:custom_name={"text":"Extra Life","color":"aqua","italic":false}]
execute store result score @s TempCalc run clear @s minecraft:heart_of_the_sea[minecraft:custom_data={mm_shop_extralife_display:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:heart_of_the_sea[minecraft:custom_data={mm_shop_extralife_display:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:heart_of_the_sea[minecraft:custom_data={mm_shop_extralife_display:1b},minecraft:custom_name={"text":"Extra Life","color":"aqua","italic":false}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_extralife_display:1b}}}]}] run clear @s minecraft:heart_of_the_sea[minecraft:custom_data={mm_shop_extralife_display:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_extralife_display:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:heart_of_the_sea[minecraft:custom_data={mm_shop_extralife_display:1b},minecraft:custom_name={"text":"Extra Life","color":"aqua","italic":false}]

#mm_shop_extralife_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s weapon.offhand with minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}]
execute store result score @s TempCalc run clear @s minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s weapon.offhand with minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={equipment:{offhand:{components:{"minecraft:custom_data":{mm_shop_extralife_real:1b}}}}}] run clear @s minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={equipment:{offhand:{components:{"minecraft:custom_data":{mm_shop_extralife_real:1b}}}}}] run item replace entity @s weapon.offhand with minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}]

#mm_shop_detective_glow_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:spyglass[minecraft:custom_data={mm_shop_detective_glow_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:spyglass[minecraft:custom_data={mm_shop_detective_glow_real:1b},minecraft:custom_name={"text":"Make Players Glow","color":"aqua","italic":false}]
execute store result score @s TempCalc run clear @s minecraft:spyglass[minecraft:custom_data={mm_shop_detective_glow_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:spyglass[minecraft:custom_data={mm_shop_detective_glow_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:spyglass[minecraft:custom_data={mm_shop_detective_glow_real:1b},minecraft:custom_name={"text":"Make Players Glow","color":"aqua","italic":false}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_detective_glow_real:1b}}}]}] run clear @s minecraft:spyglass[minecraft:custom_data={mm_shop_detective_glow_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_detective_glow_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:spyglass[minecraft:custom_data={mm_shop_detective_glow_real:1b},minecraft:custom_name={"text":"Make Players Glow","color":"aqua","italic":false}]

#mm_shop_freeze_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:ice[minecraft:custom_data={mm_shop_freeze_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:ice[minecraft:custom_data={mm_shop_freeze_real:1b},minecraft:custom_name={"text":"Freeze Murderers","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:ice[minecraft:custom_data={mm_shop_freeze_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:ice[minecraft:custom_data={mm_shop_freeze_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:ice[minecraft:custom_data={mm_shop_freeze_real:1b},minecraft:custom_name={"text":"Freeze Murderers","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_freeze_real:1b}}}]}] run clear @s minecraft:ice[minecraft:custom_data={mm_shop_freeze_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_freeze_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:ice[minecraft:custom_data={mm_shop_freeze_real:1b},minecraft:custom_name={"text":"Freeze Murderers","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_shop_darkness_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:sculk[minecraft:custom_data={mm_shop_darkness_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:sculk[minecraft:custom_data={mm_shop_darkness_real:1b},minecraft:custom_name={"text":"Give Players Darkness","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:sculk[minecraft:custom_data={mm_shop_darkness_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:sculk[minecraft:custom_data={mm_shop_darkness_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:sculk[minecraft:custom_data={mm_shop_darkness_real:1b},minecraft:custom_name={"text":"Give Players Darkness","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_darkness_real:1b}}}]}] run clear @s minecraft:sculk[minecraft:custom_data={mm_shop_darkness_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_darkness_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:sculk[minecraft:custom_data={mm_shop_darkness_real:1b},minecraft:custom_name={"text":"Give Players Darkness","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_shop_murderer_deceive_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:player_head[minecraft:custom_data={mm_shop_murderer_deceive_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:player_head[minecraft:custom_data={mm_shop_murderer_deceive_real:1b},minecraft:custom_name={"text":"Transform into random player","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:player_head[minecraft:custom_data={mm_shop_murderer_deceive_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:player_head[minecraft:custom_data={mm_shop_murderer_deceive_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:player_head[minecraft:custom_data={mm_shop_murderer_deceive_real:1b},minecraft:custom_name={"text":"Transform into random player","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_murderer_deceive_real:1b}}}]}] run clear @s minecraft:player_head[minecraft:custom_data={mm_shop_murderer_deceive_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_murderer_deceive_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:player_head[minecraft:custom_data={mm_shop_murderer_deceive_real:1b},minecraft:custom_name={"text":"Transform into random player","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_shop_rocket_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:crossbow[minecraft:custom_data={mm_shop_rocket_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:crossbow[minecraft:custom_data={mm_shop_rocket_real:1b},minecraft:custom_name={"text":"Rocket Launcher","color":"aqua","italic":false},minecraft:enchantments={"minecraft:multishot":1},minecraft:charged_projectiles=[{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16711680],has_trail:false,has_twinkle:false}],flight_duration:1}}},{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16711680],has_trail:false,has_twinkle:false}],flight_duration:1}}},{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16711680],has_trail:false,has_twinkle:false}],flight_duration:1}}}],minecraft:tooltip_display={hidden_components:["minecraft:charged_projectiles"]}]
execute store result score @s TempCalc run clear @s minecraft:crossbow[minecraft:custom_data={mm_shop_rocket_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:crossbow[minecraft:custom_data={mm_shop_rocket_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:crossbow[minecraft:custom_data={mm_shop_rocket_real:1b},minecraft:custom_name={"text":"Rocket Launcher","color":"aqua","italic":false},minecraft:enchantments={"minecraft:multishot":1},minecraft:charged_projectiles=[{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16711680],has_trail:false,has_twinkle:false}],flight_duration:1}}},{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16711680],has_trail:false,has_twinkle:false}],flight_duration:1}}},{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16711680],has_trail:false,has_twinkle:false}],flight_duration:1}}}],minecraft:tooltip_display={hidden_components:["minecraft:charged_projectiles"]}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_rocket_real:1b}}}]}] run clear @s minecraft:crossbow[minecraft:custom_data={mm_shop_rocket_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_rocket_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:crossbow[minecraft:custom_data={mm_shop_rocket_real:1b},minecraft:custom_name={"text":"Rocket Launcher","color":"aqua","italic":false},minecraft:enchantments={"minecraft:multishot":1},minecraft:charged_projectiles=[{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16711680],has_trail:false,has_twinkle:false}],flight_duration:1}}},{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16711680],has_trail:false,has_twinkle:false}],flight_duration:1}}},{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[16711680],has_trail:false,has_twinkle:false}],flight_duration:1}}}],minecraft:tooltip_display={hidden_components:["minecraft:charged_projectiles"]}]

#mm_oneshot_arrow
execute store success score @s TempCalc if items entity @s player.cursor minecraft:arrow[minecraft:custom_data={mm_oneshot_arrow:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.5 with minecraft:arrow[minecraft:custom_data={mm_oneshot_arrow:1b}]
execute store result score @s TempCalc run clear @s minecraft:arrow[minecraft:custom_data={mm_oneshot_arrow:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:arrow[minecraft:custom_data={mm_oneshot_arrow:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.5 with minecraft:arrow[minecraft:custom_data={mm_oneshot_arrow:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:5b,components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}]}] run clear @s minecraft:arrow[minecraft:custom_data={mm_oneshot_arrow:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:5b,components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}]}] run item replace entity @s hotbar.5 with minecraft:arrow[minecraft:custom_data={mm_oneshot_arrow:1b}]

#mm_shop_killsound_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:bone[minecraft:custom_data={mm_shop_killsound_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:bone[minecraft:custom_data={mm_shop_killsound_real:1b},minecraft:custom_name={"text":"Fake Kill Sound","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:bone[minecraft:custom_data={mm_shop_killsound_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:bone[minecraft:custom_data={mm_shop_killsound_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:bone[minecraft:custom_data={mm_shop_killsound_real:1b},minecraft:custom_name={"text":"Fake Kill Sound","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_killsound_real:1b}}}]}] run clear @s minecraft:bone[minecraft:custom_data={mm_shop_killsound_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_killsound_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:bone[minecraft:custom_data={mm_shop_killsound_real:1b},minecraft:custom_name={"text":"Fake Kill Sound","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_shop_swap_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:stick[minecraft:custom_data={mm_shop_swap_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:stick[minecraft:custom_data={mm_shop_swap_real:1b},minecraft:item_model="minecraft:ender_pearl",minecraft:custom_name={"text":"Swap","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:stick[minecraft:custom_data={mm_shop_swap_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:stick[minecraft:custom_data={mm_shop_swap_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:stick[minecraft:custom_data={mm_shop_swap_real:1b},minecraft:item_model="minecraft:ender_pearl",minecraft:custom_name={"text":"Swap","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_swap_real:1b}}}]}] run clear @s minecraft:stick[minecraft:custom_data={mm_shop_swap_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_swap_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:stick[minecraft:custom_data={mm_shop_swap_real:1b},minecraft:item_model="minecraft:ender_pearl",minecraft:custom_name={"text":"Swap","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_shop_frenzy_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:arrow[minecraft:custom_data={mm_shop_frenzy_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:arrow[minecraft:custom_data={mm_shop_frenzy_real:1b},minecraft:custom_name={"text":"Detective Rapid-Fires Arrows","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:arrow[minecraft:custom_data={mm_shop_frenzy_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:arrow[minecraft:custom_data={mm_shop_frenzy_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:arrow[minecraft:custom_data={mm_shop_frenzy_real:1b},minecraft:custom_name={"text":"Detective Rapid-Fires Arrows","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_frenzy_real:1b}}}]}] run clear @s minecraft:arrow[minecraft:custom_data={mm_shop_frenzy_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_frenzy_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:arrow[minecraft:custom_data={mm_shop_frenzy_real:1b},minecraft:custom_name={"text":"Detective Rapid-Fires Arrows","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_shop_smell_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:rabbit_foot[minecraft:custom_data={mm_shop_smell_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:rabbit_foot[minecraft:custom_data={mm_shop_smell_real:1b},minecraft:custom_name={"text":"Detect Players","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:rabbit_foot[minecraft:custom_data={mm_shop_smell_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:rabbit_foot[minecraft:custom_data={mm_shop_smell_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:rabbit_foot[minecraft:custom_data={mm_shop_smell_real:1b},minecraft:custom_name={"text":"Detect Players","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_smell_real:1b}}}]}] run clear @s minecraft:rabbit_foot[minecraft:custom_data={mm_shop_smell_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_smell_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:rabbit_foot[minecraft:custom_data={mm_shop_smell_real:1b},minecraft:custom_name={"text":"Detect Players","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_shop_hear_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:sculk_sensor[minecraft:custom_data={mm_shop_hear_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:sculk_sensor[minecraft:custom_data={mm_shop_hear_real:1b},minecraft:custom_name={"text":"Hear Murderer","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:sculk_sensor[minecraft:custom_data={mm_shop_hear_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:sculk_sensor[minecraft:custom_data={mm_shop_hear_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:sculk_sensor[minecraft:custom_data={mm_shop_hear_real:1b},minecraft:custom_name={"text":"Hear Murderer","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_hear_real:1b}}}]}] run clear @s minecraft:sculk_sensor[minecraft:custom_data={mm_shop_hear_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_hear_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:sculk_sensor[minecraft:custom_data={mm_shop_hear_real:1b},minecraft:custom_name={"text":"Hear Murderer","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_shop_sight_real
execute store success score @s TempCalc if items entity @s player.cursor minecraft:ender_eye[minecraft:custom_data={mm_shop_sight_real:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.4 with minecraft:ender_eye[minecraft:custom_data={mm_shop_sight_real:1b},minecraft:custom_name={"text":"See Your Target","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:ender_eye[minecraft:custom_data={mm_shop_sight_real:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:ender_eye[minecraft:custom_data={mm_shop_sight_real:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.4 with minecraft:ender_eye[minecraft:custom_data={mm_shop_sight_real:1b},minecraft:custom_name={"text":"See Your Target","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_sight_real:1b}}}]}] run clear @s minecraft:ender_eye[minecraft:custom_data={mm_shop_sight_real:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:4b,components:{"minecraft:custom_data":{mm_shop_sight_real:1b}}}]}] run item replace entity @s hotbar.4 with minecraft:ender_eye[minecraft:custom_data={mm_shop_sight_real:1b},minecraft:custom_name={"text":"See Your Target","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_parkour_reset
execute store success score @s TempCalc if items entity @s player.cursor minecraft:paper[minecraft:custom_data={mm_parkour_reset:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.3 with minecraft:paper[minecraft:custom_data={mm_parkour_reset:1b},minecraft:custom_name={"text":"Back to Checkpoint","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:paper[minecraft:custom_data={mm_parkour_reset:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:paper[minecraft:custom_data={mm_parkour_reset:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.3 with minecraft:paper[minecraft:custom_data={mm_parkour_reset:1b},minecraft:custom_name={"text":"Back to Checkpoint","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:3b,components:{"minecraft:custom_data":{mm_parkour_reset:1b}}}]}] run clear @s minecraft:paper[minecraft:custom_data={mm_parkour_reset:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:3b,components:{"minecraft:custom_data":{mm_parkour_reset:1b}}}]}] run item replace entity @s hotbar.3 with minecraft:paper[minecraft:custom_data={mm_parkour_reset:1b},minecraft:custom_name={"text":"Back to Checkpoint","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_parkour_restart
execute store success score @s TempCalc if items entity @s player.cursor minecraft:paper[minecraft:custom_data={mm_parkour_restart:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.5 with minecraft:paper[minecraft:custom_data={mm_parkour_restart:1b},minecraft:item_model="minecraft:red_bed",minecraft:custom_name={"text":"Back to Start","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute store result score @s TempCalc run clear @s minecraft:paper[minecraft:custom_data={mm_parkour_restart:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:paper[minecraft:custom_data={mm_parkour_restart:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.5 with minecraft:paper[minecraft:custom_data={mm_parkour_restart:1b},minecraft:item_model="minecraft:red_bed",minecraft:custom_name={"text":"Back to Start","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:5b,components:{"minecraft:custom_data":{mm_parkour_restart:1b}}}]}] run clear @s minecraft:paper[minecraft:custom_data={mm_parkour_restart:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:5b,components:{"minecraft:custom_data":{mm_parkour_restart:1b}}}]}] run item replace entity @s hotbar.5 with minecraft:paper[minecraft:custom_data={mm_parkour_restart:1b},minecraft:item_model="minecraft:red_bed",minecraft:custom_name={"text":"Back to Start","color":"aqua","italic":false},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647}]

#mm_range_throw
execute store success score @s TempCalc if items entity @s player.cursor minecraft:iron_sword[minecraft:custom_data={mm_range_throw:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.1 with minecraft:iron_sword[minecraft:unbreakable={},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647},minecraft:attribute_modifiers=[{id:"mm:zero_damage",type:"attack_damage",amount:0.01,operation:"add_value",slot:"mainhand"}],minecraft:custom_data={mm_range_throw:1b}]
execute store result score @s TempCalc run clear @s minecraft:iron_sword[minecraft:custom_data={mm_range_throw:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:iron_sword[minecraft:custom_data={mm_range_throw:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.1 with minecraft:iron_sword[minecraft:unbreakable={},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647},minecraft:attribute_modifiers=[{id:"mm:zero_damage",type:"attack_damage",amount:0.01,operation:"add_value",slot:"mainhand"}],minecraft:custom_data={mm_range_throw:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:1b,components:{"minecraft:custom_data":{mm_range_throw:1b}}}]}] run clear @s minecraft:iron_sword[minecraft:custom_data={mm_range_throw:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:1b,components:{"minecraft:custom_data":{mm_range_throw:1b}}}]}] run item replace entity @s hotbar.1 with minecraft:iron_sword[minecraft:unbreakable={},minecraft:food={nutrition:0,saturation:0,can_always_eat:true},minecraft:consumable={consume_seconds:2147483647},minecraft:attribute_modifiers=[{id:"mm:zero_damage",type:"attack_damage",amount:0.01,operation:"add_value",slot:"mainhand"}],minecraft:custom_data={mm_range_throw:1b}]

#mm_range_bow
execute store success score @s TempCalc if items entity @s player.cursor minecraft:bow[minecraft:custom_data={mm_range_bow:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.7 with minecraft:bow[minecraft:enchantments={"minecraft:infinity":1},minecraft:unbreakable={},minecraft:custom_data={mm_range_bow:1b}]
execute store result score @s TempCalc run clear @s minecraft:bow[minecraft:custom_data={mm_range_bow:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:bow[minecraft:custom_data={mm_range_bow:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.7 with minecraft:bow[minecraft:enchantments={"minecraft:infinity":1},minecraft:unbreakable={},minecraft:custom_data={mm_range_bow:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:7b,components:{"minecraft:custom_data":{mm_range_bow:1b}}}]}] run clear @s minecraft:bow[minecraft:custom_data={mm_range_bow:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:7b,components:{"minecraft:custom_data":{mm_range_bow:1b}}}]}] run item replace entity @s hotbar.7 with minecraft:bow[minecraft:enchantments={"minecraft:infinity":1},minecraft:unbreakable={},minecraft:custom_data={mm_range_bow:1b}]

#mm_range_arrow
execute store success score @s TempCalc if items entity @s player.cursor minecraft:arrow[minecraft:custom_data={mm_range_arrow:1b}]
execute if score @s TempCalc matches 1 run item replace entity @s player.cursor with air
execute if score @s TempCalc matches 1 run item replace entity @s hotbar.8 with minecraft:arrow[minecraft:custom_data={mm_range_arrow:1b}]
execute store result score @s TempCalc run clear @s minecraft:arrow[minecraft:custom_data={mm_range_arrow:1b}] 0
execute if score @s TempCalc matches 2.. run clear @s minecraft:arrow[minecraft:custom_data={mm_range_arrow:1b}]
execute if score @s TempCalc matches 2.. run item replace entity @s hotbar.8 with minecraft:arrow[minecraft:custom_data={mm_range_arrow:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:8b,components:{"minecraft:custom_data":{mm_range_arrow:1b}}}]}] run clear @s minecraft:arrow[minecraft:custom_data={mm_range_arrow:1b}]
execute if score @s TempCalc matches 1 unless entity @s[nbt={Inventory:[{Slot:8b,components:{"minecraft:custom_data":{mm_range_arrow:1b}}}]}] run item replace entity @s hotbar.8 with minecraft:arrow[minecraft:custom_data={mm_range_arrow:1b}]