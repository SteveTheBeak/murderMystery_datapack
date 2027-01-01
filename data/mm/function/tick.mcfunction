#Give all players saturation
effect give @a minecraft:saturation infinite 199 true

#BUTTONS | PATH 1
function mm:controls_tick

#DEBUG SETTINGS | PATH 2
function mm:debug_tick

#Music
execute unless score PvpTimer pvptimer matches 0.. if score #timer mm_music matches 1.. run scoreboard players remove #timer mm_music 1
execute unless score PvpTimer pvptimer matches 0.. if score #timer mm_music matches 1 run function mm:music/next

#Add no damage attribute to new players
execute as @a unless score @s joined matches 0..1 run attribute @s minecraft:attack_damage base set 0
execute as @a unless score @s joined matches 0..1 run scoreboard players set @s joined 1

#Mutant punches only do damage when a grab is possible
execute as @a[team=mutant] run attribute @s minecraft:attack_damage base set 0.001
execute if entity @a[tag=mm_grabbed] as @a[team=mutant] run attribute @s minecraft:attack_damage base set 0
execute as @a[team=mutant,scores={MutantCooldown=1..}] run attribute @s minecraft:attack_damage base set 0
execute as @a[team=!mutant] run attribute @s minecraft:attack_damage base set 0
execute as @a[team=mutant,scores={MutantCooldown=1..}] run function mm:mutant/cooldown_bar

#Parkour checkpoints
execute as @a[x=176,y=-52,z=-1255,dx=0,dy=0,dz=0] unless score @s ParkourCP matches 0 run function mm:parkour/checkpoint {cp:0}
execute as @a[x=243,y=1,z=-1242,dx=0,dy=0,dz=0] unless score @s ParkourCP matches 1 run function mm:parkour/checkpoint {cp:1}
execute as @a[x=166,y=38,z=-1251,dx=0,dy=0,dz=0] unless score @s ParkourCP matches 2 run function mm:parkour/checkpoint {cp:2}
execute as @a[x=245,y=69,z=-1239,dx=0,dy=0,dz=0] unless score @s ParkourCP matches 3 run function mm:parkour/checkpoint {cp:3}
execute as @a[x=179,y=117,z=-1223,dx=0,dy=0,dz=0] unless score @s ParkourCP matches 4 run function mm:parkour/checkpoint {cp:4}
execute as @a[x=256,y=167,z=-1264,dx=0,dy=0,dz=0] unless score @s ParkourCP matches 5 run function mm:parkour/checkpoint {cp:5}
execute as @a[x=241,y=212,z=-1216,dx=0,dy=0,dz=0] unless score @s ParkourCP matches 6 run function mm:parkour/checkpoint {cp:6}
execute as @a[x=204,y=267,z=-1254,dx=0,dy=0,dz=0] unless score @s ParkourCP matches 7 run function mm:parkour/checkpoint {cp:7}

#Ensure players don't fall through the void during parkour
execute as @a[tag=in_parkour] at @s positioned ~ -75 ~ if entity @s[dy=10] run function mm:parkour/reset

#Check for parkour items
execute as @a if items entity @s hotbar.5 *[minecraft:custom_data={mm_parkour_reset:1b}] if items entity @s hotbar.3 *[minecraft:custom_data={mm_parkour_restart:1b}] run function mm:parkour/give_items

scoreboard players add ShopClock temp 1
execute unless score ShopClock temp matches ..9 run scoreboard players set ShopClock temp 0

#GAME START COUNTDOWN
execute if score Countdown timer matches 1.. run scoreboard players remove Countdown timer 1
execute if score Countdown timer matches 100 run title @a title {"text":"5","color":"yellow","bold":true}
execute if score Countdown timer matches 100 at @a run playsound minecraft:block.note_block.pling block @a ~ ~ ~ 2 1.2
execute if score Countdown timer matches 80 run title @a title {"text":"4","color":"yellow","bold":true}
execute if score Countdown timer matches 80 at @a run playsound minecraft:block.note_block.pling block @a ~ ~ ~ 2 1.2
execute if score Countdown timer matches 60 run title @a title {"text":"3","color":"yellow","bold":true}
execute if score Countdown timer matches 60 at @a run playsound minecraft:block.note_block.pling block @a ~ ~ ~ 2 1.2
execute if score Countdown timer matches 40 run title @a title {"text":"2","color":"yellow","bold":true}
execute if score Countdown timer matches 40 at @a run playsound minecraft:block.note_block.pling block @a ~ ~ ~ 2 1.2
execute if score Countdown timer matches 20 run title @a title {"text":"1","color":"yellow","bold":true}
execute if score Countdown timer matches 20 at @a run playsound minecraft:block.note_block.pling block @a ~ ~ ~ 2 1.2

#Stats display board
execute unless score PvpTimer pvptimer matches 0.. run function mm:stats/update_display

#Reset pool table in airship by killing sulfur cubes
execute if score MapSelectIndex config matches 1 if score Countdown timer matches 80 run kill @e[x=63,y=-20,z=88,dx=181,dy=-50,dz=-92,type=sulfur_cube]
execute if score MapSelectIndex config matches 1 if score Countdown timer matches 20 run kill @e[x=63,y=-20,z=88,dx=181,dy=-50,dz=-92,type=sulfur_cube]

#IMMEDIATE START | PATH 3
execute if score Countdown timer matches 0 run function mm:game/immediate_start

execute if score PvpTimer pvptimer matches 0.. run function mm:death_manager/logic
execute as @a[tag=mm_dead] at @s if score PvpTimer pvptimer matches 0.. if score @s EnforceTimer matches 1.. run function mm:death_manager/enforce_position
execute as @a[tag=mm_dead] if score @s EnforceTimer matches 1.. run scoreboard players remove @s EnforceTimer 1
execute as @a[tag=mm_dead] if score @s EnforceTimer matches 0 run tag @s remove mm_dead

#For museum map shady alley
execute as @a if score @s mm_disc_cd matches 1.. run scoreboard players remove @s mm_disc_cd 1
execute as @a unless score @s mm_disc_cd matches -2147483648..2147483647 run scoreboard players set @s mm_disc_cd 0
execute as @a if score @s mm_disc_cd matches ..0 if entity @s[x=-421,y=9,z=683,distance=..64] run stopsound @s record
execute as @a if score @s mm_disc_cd matches ..0 if entity @s[x=-421,y=9,z=683,distance=..64] run playsound minecraft:music_disc.mellohi record @s -421 9 683 4 1
execute as @a if score @s mm_disc_cd matches ..0 if entity @s[x=-421,y=9,z=683,distance=..64] run scoreboard players set @s mm_disc_cd 1920

#Backrooms logic
#BACKROOMS RIFTS | walk-rift detection + entrant processing
execute if score MapSelectIndex config matches 5 if score PvpTimer pvptimer matches 0.. run function mm:backrooms/backrooms_tick

function mm:backrooms/level_run_press

#door0 logic
execute if score #door0 timer matches 212.. as @e[type=block_display,tag=run_door0] at @s run rotate @s ~-9 ~
execute if score #door0 timer matches 142..151 as @e[type=block_display,tag=run_door0] at @s run rotate @s ~9 ~
#Start sliding player forward
execute if score #door0 timer matches 216 as @a[tag=door_clicked] run tp @s 291.5 -56 -165.5
execute if score #door0 timer matches 216 as @a[tag=door_clicked] run effect give @s minecraft:slowness 13 255 true
execute if score #door0 timer matches 216 as @a[tag=door_clicked] run effect give @s minecraft:resistance 13 255 true
execute if score #door0 timer matches 1..216 as @a[tag=door_clicked] at @s run tp @s ~ ~ ~0.05
#Ensure they make it to the end
execute if score #door0 timer matches 1 as @a[tag=door_clicked] at @s run tp @s 291 -56 -155
execute if score #door0 timer matches 1.. run scoreboard players remove #door0 timer 1

#door1 logic
execute if score #door1 timer matches 212.. as @e[type=block_display,tag=run_door1] at @s run rotate @s ~9 ~
execute if score #door1 timer matches 142..151 as @e[type=block_display,tag=run_door1] at @s run rotate @s ~-9 ~
#Start sliding player forward
execute if score #door1 timer matches 216 as @a[tag=door_clicked] run tp @s 235.5 -56 -345.5
execute if score #door1 timer matches 216 as @a[tag=door_clicked] run effect give @s minecraft:slowness 13 255 true
execute if score #door1 timer matches 216 as @a[tag=door_clicked] run effect give @s minecraft:resistance 13 255 true
execute if score #door1 timer matches 1..216 as @a[tag=door_clicked] at @s run tp @s ~ ~ ~-0.05
#Ensure they make it to the end
execute if score #door1 timer matches 1 as @a[tag=door_clicked] at @s run tp @s 235 -56 -357
execute if score #door1 timer matches 1.. run scoreboard players remove #door1 timer 1

#door37 logic
execute if score #door37 timer matches 212.. as @e[type=block_display,tag=run_door37] at @s run rotate @s ~-9 ~
execute if score #door37 timer matches 142..151 as @e[type=block_display,tag=run_door37] at @s run rotate @s ~9 ~
#Start sliding player forward
execute if score #door37 timer matches 216 as @a[tag=door_clicked] run tp @s 401.5 -56 -162.5
execute if score #door37 timer matches 216 as @a[tag=door_clicked] run effect give @s minecraft:slowness 13 255 true
execute if score #door37 timer matches 216 as @a[tag=door_clicked] run effect give @s minecraft:resistance 13 255 true
execute if score #door37 timer matches 1..216 as @a[tag=door_clicked] at @s run tp @s ~ ~ ~0.05
#Ensure they make it to the end
execute if score #door37 timer matches 1 as @a[tag=door_clicked] at @s run tp @s 401 -56 -152
execute if score #door37 timer matches 1.. run scoreboard players remove #door37 timer 1

#Level 1 lights
execute if score #backrooms_lights timer matches 2700 run fill 209 -52 -347 325 -52 -264 minecraft:waxed_exposed_copper_bulb[lit=true] replace waxed_copper_bulb
execute if score #backrooms_lights timer matches 1800 run fill 209 -52 -347 325 -52 -264 minecraft:waxed_weathered_copper_bulb[lit=true] replace waxed_exposed_copper_bulb
execute if score #backrooms_lights timer matches 900 run fill 209 -52 -347 325 -52 -264 minecraft:waxed_oxidized_copper_bulb[lit=true] replace waxed_weathered_copper_bulb
execute if score #backrooms_lights timer matches 2 run fill 209 -52 -347 325 -52 -264 minecraft:waxed_oxidized_copper_bulb[lit=false] replace waxed_oxidized_copper_bulb
execute if score #backrooms_lights timer matches 1.. run scoreboard players remove #backrooms_lights timer 1

#Spawn smilers in level 1
execute if score #backrooms_lights timer matches 1800 run function mm:backrooms/smiler_spawn
execute as @e[type=zombie,tag=ai_1] at @s run tp @e[type=mannequin,tag=smiler_1] @s
execute as @e[type=zombie,tag=ai_2] at @s run tp @e[type=mannequin,tag=smiler_2] @s
execute as @e[type=zombie,tag=ai_3] at @s run tp @e[type=mannequin,tag=smiler_3] @s
execute as @e[type=zombie,tag=ai_4] at @s run tp @e[type=mannequin,tag=smiler_4] @s
execute as @e[type=zombie,tag=ai_5] at @s run tp @e[type=mannequin,tag=smiler_5] @s

#Run function to clear totem display after used
function mm:shop/clear_extralife_display

#Run function to start detective frenzy
function mm:shop/frenzy_tick

#Run function to give back sword after freeze
function mm:shop/freeze_tick

#Run function to enable the decoy
function mm:shop/decoy_tick

#Run function to enable mutant smell
execute if score #smellTimer timer matches 1.. run function mm:shop/smell_tick

#Run function to enable mutant hear
execute if score #hearTimer timer matches 1.. run function mm:shop/hear_tick

#Run function to enable mutant sight
execute if score #sightTimer timer matches 1.. run function mm:shop/sight_tick

#Enable fly_tick function
function mm:throw_sword/fly_tick

#Game info button
scoreboard players enable @a GameInfo
execute as @a[scores={GameInfo=1..}] run function mm:game/show_game_info

#Particles on spectators hit by the sword
execute as @a[scores={SpectatorEffects=1..},gamemode=spectator] at @s run particle cloud ^ ^ ^-0.5 0 -0.5 0 0 5 force
scoreboard players remove @a[scores={SpectatorEffects=1..}] SpectatorEffects 1

#Mutant carrying the target
execute if entity @a[tag=mm_grabbed] run function mm:mutant/carry_tick
execute if entity @e[type=armor_stand,tag=mm_carry] unless entity @a[tag=mm_thrown] unless entity @a[team=mutant] run function mm:mutant/drop
execute if entity @e[type=armor_stand,tag=mm_carry] unless entity @a[tag=mm_grabbed,gamemode=!spectator] run function mm:mutant/drop

#GOLD DROP
execute if score PvpTimer pvptimer matches 0.. run function mm:gold/gold_tick

#Tag any freshly-dropped gold so it survives cleanup and is identifiable for pickup later
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{id:"minecraft:gold_ingot",components:{"minecraft:custom_data":{mm_gold:1b}}}}] run tag @s add mm_gold
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{id:"minecraft:gold_ingot",components:{"minecraft:custom_data":{mm_gold:1b}}}}] run tag @s add keep

#Tag purchased shop items so they survive cleanup too
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_invisibility_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_speed_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_bow_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_extralife_display:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_detective_glow_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_freeze_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_darkness_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_murderer_deceive_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_rocket_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_killsound_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_swap_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_frenzy_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_smell_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_hear_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_shop_sight_real:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{id:"minecraft:trial_key"}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{id:"minecraft:ominous_trial_key"}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{id:"minecraft:rotten_flesh"}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{id:"minecraft:pumpkin_seeds"}}] run tag @s add keep
#Tag parkour items for same reason
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_reset:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_parkour_restart:1b}}}}] run tag @s add keep
#Shooting range
function mm:shooting_range/tick
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_range_throw:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_range_bow:1b}}}}] run tag @s add keep
execute as @e[type=item,tag=!mm_sorted,nbt={Item:{components:{"minecraft:custom_data":{mm_range_arrow:1b}}}}] run tag @s add keep

#All items on the ground have now been checked
tag @e[type=item] add mm_sorted

#Regive purchased shop items that got hotkey-swapped with the murderer's sword or detective's bow/arrow
function mm:shop/stop_swap

#SWORD
#Wipe and reassign only if the correct weapon isn't already in place
execute as @a[team=murderer] if score @s SwordAway matches 0 if score @s MeleeCooldown matches ..0 unless entity @s[nbt={Inventory:[{Slot:1b,components:{"minecraft:custom_data":{mm_throw:1b}}}]}] run clear @s minecraft:iron_sword[minecraft:custom_data={mm_throw:1b}]
execute as @a[team=murderer] if score @s SwordAway matches 0 if score @s MeleeCooldown matches ..0 unless entity @s[nbt={Inventory:[{Slot:1b,components:{"minecraft:custom_data":{mm_throw:1b}}}]}] run function mm:throw_sword/give_throwable

#Force-remove any dropped sword sitting on the ground
kill @e[type=item,tag=!keep]

#Decrement mutant throw cooldown
execute as @a[scores={MutantCooldown=1..}] run scoreboard players remove @s MutantCooldown 1

#Demote detective that rejoins the game to innocent
execute as @a[scores={Left=1..},team=detective] run clear @s minecraft:bow[minecraft:custom_data={mm_bow:1b}]
execute as @a[scores={Left=1..},team=detective] run clear @s minecraft:arrow[minecraft:custom_data={mm_arrow:1b}]
execute as @a[scores={Left=1..},team=detective] run team join innocent @s
scoreboard players set @a[scores={Left=1..}] Left 0

#BOW/ARROW
#Bow: always enforce, same pattern as the sword
execute as @a[team=detective] unless entity @s[nbt={Inventory:[{Slot:7b,components:{"minecraft:custom_data":{mm_bow:1b}}}]}] run clear @s minecraft:bow[minecraft:custom_data={mm_bow:1b}]
execute as @a[team=detective] unless entity @s[nbt={Inventory:[{Slot:7b,components:{"minecraft:custom_data":{mm_bow:1b}}}]}] run item replace entity @s hotbar.7 with minecraft:bow[minecraft:enchantments={"minecraft:infinity":1},minecraft:enchantment_glint_override=false,minecraft:unbreakable={},minecraft:custom_data={mm_bow:1b}]

#Arrow: only present when off cooldown
execute as @a[team=detective] if score @s BowCooldown matches ..0 unless entity @s[nbt={Inventory:[{Slot:8b,components:{"minecraft:custom_data":{mm_arrow:1b}}}]}] run clear @s minecraft:arrow[minecraft:custom_data={mm_arrow:1b}]
execute as @a[team=detective] if score @s BowCooldown matches ..0 unless entity @s[nbt={Inventory:[{Slot:8b,components:{"minecraft:custom_data":{mm_arrow:1b}}}]}] run item replace entity @s hotbar.8 with minecraft:arrow[minecraft:custom_data={mm_arrow:1b}] 1

#Arrow: strip any stray copy while on cooldown (it shouldn't exist anywhere during this window)
execute as @a[team=detective] if score @s BowCooldown matches 1.. run clear @s minecraft:arrow[minecraft:custom_data={mm_arrow:1b}]

#Disable picking up stray one-shot arrows 
execute as @e[type=arrow,tag=!mm_handled,nbt={item:{components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}}] run data merge entity @s {pickup:0b}
execute as @e[type=arrow,tag=!mm_handled,nbt={item:{components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}}] run function mm:shop/clear_item with entity @s
execute as @e[type=arrow,tag=!mm_handled,nbt={item:{components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}}] run tag @s add mm_handled

#Detective bow pickup — visual only, proximity-based, innocents only
execute as @e[tag=mm_detective_pickup] at @s as @a[team=innocent,distance=..1.5,sort=nearest,limit=1] at @s run function mm:death_manager/become_detective


#Detect and correct any duplicate copies of the throwable sword in inventory
execute as @a[team=murderer] store result score @s TempCalc run clear @s minecraft:iron_sword[minecraft:custom_data={mm_throw:1b}] 0
execute as @a[team=murderer] if score @s TempCalc matches 2.. run clear @s minecraft:iron_sword[minecraft:custom_data={mm_throw:1b}]
execute as @a[team=murderer] if score @s TempCalc matches 2.. run function mm:throw_sword/give_throwable
#Same for the fake cooldown sword
execute as @a[team=murderer] store result score @s TempCalc run clear @s minecraft:iron_sword[minecraft:custom_data={mm_fake:1b}] 0
execute as @a[team=murderer] if score @s TempCalc matches 2.. run clear @s minecraft:iron_sword[minecraft:custom_data={mm_fake:1b}]
execute as @a[team=murderer] if score @s TempCalc matches 2.. run item replace entity @s hotbar.1 with minecraft:iron_sword[minecraft:attribute_modifiers=[{id:"mm:zero_damage",type:"attack_damage",amount:0,operation:"add_value",slot:"mainhand"},{id:"mm:zero_knockback",type:"attack_knockback",amount:0,operation:"add_value",slot:"mainhand"}],minecraft:custom_data={mm_fake:1b}]

#Detective's bow and arrow
execute as @a[team=detective] store result score @s TempCalc run clear @s minecraft:bow[minecraft:custom_data={mm_bow:1b}] 0
execute as @a[team=detective] if score @s TempCalc matches 2.. run clear @s minecraft:bow[minecraft:custom_data={mm_bow:1b}]
execute as @a[team=detective] if score @s TempCalc matches 2.. run item replace entity @s hotbar.7 with minecraft:bow[minecraft:enchantments={"minecraft:infinity":1},minecraft:enchantment_glint_override=false,minecraft:unbreakable={},minecraft:custom_data={mm_bow:1b}]

execute as @a[team=detective] store result score @s TempCalc run clear @s minecraft:arrow[minecraft:custom_data={mm_arrow:1b}] 0
execute as @a[team=detective] if score @s TempCalc matches 2.. run clear @s minecraft:arrow[minecraft:custom_data={mm_arrow:1b}]
execute as @a[team=detective] if score @s TempCalc matches 2.. run item replace entity @s hotbar.8 with minecraft:arrow[minecraft:custom_data={mm_arrow:1b}] 1

#Convert picked-up gold into score, then remove the physical copies entirely
execute as @a store result score @s TempCalc run clear @s minecraft:gold_ingot[minecraft:custom_data={mm_gold:1b}] 0
execute as @a if score @s TempCalc matches 1.. run scoreboard players operation @s gold += @s TempCalc
execute as @a if score @s TempCalc matches 1.. run clear @s minecraft:gold_ingot[minecraft:custom_data={mm_gold:1b}]
execute unless score DebugMode config matches 1 as @a if score @s TempCalc matches 1.. run scoreboard players operation @s GoldTotal += @s TempCalc

#Show gold as XP level
execute if score PvpTimer pvptimer matches 0.. as @a run function mm:gold/show_gold
execute unless score PvpTimer pvptimer matches 0.. run xp set @a 0 levels
xp set @a 0 points

#Shop is always open for living players during a round
scoreboard players set @a shopOpen 0
execute if score PvpTimer pvptimer matches 0.. run scoreboard players set @a[gamemode=!spectator] shopOpen 1

execute as @a if score @s shopOpen matches 1 run function mm:shop/enforce_all

#Failsafe: if the extra-life totem and its display icon got swapped, put them back in their correct slots before enforcement runs
execute as @a if items entity @s hotbar.4 minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}] if items entity @s weapon.offhand minecraft:heart_of_the_sea[minecraft:custom_data={mm_shop_extralife_display:1b}] run item replace entity @s weapon.offhand with minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}]
execute as @a if items entity @s hotbar.4 minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}] if items entity @s weapon.offhand minecraft:totem_of_undying[minecraft:custom_data={mm_shop_extralife_real:1b}] run item replace entity @s hotbar.4 with minecraft:heart_of_the_sea[minecraft:custom_data={mm_shop_extralife_display:1b},minecraft:custom_name={"text":"Extra Life","color":"aqua","italic":false}]

#Lock purchased shop items - no relocation, no duplication, no free refill (must run before the cursor wipe below)
execute as @a run data modify storage mm:temp3 index set value 0
execute as @a run function mm:shop/enforce_loop_real with storage mm:temp3

#If the shop bow is present but the arrow got removed by a hotkey swap, restore it
execute as @a if entity @s[nbt={Inventory:[{components:{"minecraft:custom_data":{mm_shop_bow_real:1b}}}]}] unless entity @s[nbt={Inventory:[{components:{"minecraft:custom_data":{mm_oneshot_arrow:1b}}}]}] run item replace entity @s hotbar.5 with minecraft:arrow[minecraft:custom_data={mm_oneshot_arrow:1b}]

execute as @a if score @s shopOpen matches 1 if items entity @s player.cursor *[minecraft:custom_data={mm_shop_item:1b}] run item replace entity @s player.cursor with air

#Prevent purchased shop items from being dropped
data modify storage mm:temp4 index set value 0
function mm:shop/prevent_drop_real_loop with storage mm:temp4

#Remove decoy if its owning murderer has died
execute as @a[gamemode=spectator] at @s run function mm:shop/kill_owned_decoy with entity @s

#Store position of each active player during game
execute as @a[tag=!mm_dead] if score PvpTimer pvptimer matches 1.. store result score @s LiveX run data get entity @s Pos[0]
execute as @a[tag=!mm_dead] if score PvpTimer pvptimer matches 1.. store result score @s LiveY run data get entity @s Pos[1]
execute as @a[tag=!mm_dead] if score PvpTimer pvptimer matches 1.. store result score @s LiveZ run data get entity @s Pos[2]

#Store position of detective in case they disconnect
execute as @a[team=detective] store result storage mm:detpos x int 1 run scoreboard players get @s LiveX
execute as @a[team=detective] store result storage mm:detpos y int 1 run scoreboard players get @s LiveY
execute as @a[team=detective] store result storage mm:detpos z int 1 run scoreboard players get @s LiveZ

#5 MINUTE WARNING
execute if score PvpTimer pvptimer matches 6001 run title @a title {"text":"5 minutes remaining","color":"red","bold":false}
#1 MINUTE WARNING
execute if score PvpTimer pvptimer matches 1200 run title @a title {"text":"1 minute remaining","color":"red","bold":false}
#PVPTIMER DECREASE UNTIL -1
execute if score PvpTimer pvptimer matches 1.. run scoreboard players remove PvpTimer pvptimer 1

execute if score PvpTimer pvptimer matches 1.. unless entity @a[team=detective] unless entity @e[tag=mm_detective_pickup] run function mm:death_manager/drop_detective_bow with storage mm:detpos

#Check which players are alive for early game end
execute if score PvpTimer pvptimer matches 0.. unless entity @a[team=murderer] run function mm:game/immediate_end
execute if score PvpTimer pvptimer matches 0.. unless entity @a[team=innocent] unless entity @a[team=detective] unless entity @a[team=mutant] run function mm:game/immediate_end

#Settle falling mannequin body
execute as @e[type=minecraft:mannequin,tag=falling_body] at @s if entity @s[nbt={OnGround:1b}] run data merge entity @s {immovable:1b}
execute as @e[type=minecraft:mannequin,tag=falling_body] at @s if entity @s[nbt={OnGround:1b}] run tag @s remove falling_body

#GAME END SEQUENCE | PATH 4
execute if score PvpTimer pvptimer matches 0 run function mm:game/immediate_end
execute if score PvpTimer pvptimer matches 0 run clear @a

#KILL COOLDOWN MANAGER | PATH 5
function mm:cooldown_manager/logic

#MURDERER TRACKING COMPASS | last 3 minutes only
execute if score PvpTimer pvptimer matches 1..3600 run function mm:compass/tick

#Spectator limits for moon map
#West wall
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=1077,y=200,z=-71,dx=3,dy=70,dz=412] run tp @s 1223 214 184 90 0
#North wall
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=1412,y=200,z=-71,dx=-335,dy=70,dz=-3] run tp @s 1223 214 184 90 0
#South wall
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=1077,y=200,z=341,dx=335,dy=70,dz=3] run tp @s 1223 214 184 90 0
#East wall
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=1412,y=200,z=341,dx=-3,dy=70,dz=-412] run tp @s 1223 214 184 90 0
#Bottom
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=1077,y=199,z=341,dx=335,dy=3,dz=-412] run tp @s 1223 214 184 90 0
#Top
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=1077,y=270,z=341,dx=335,dy=-3,dz=-412,type=!armor_stand] run tp @s 1223 214 184 90 0

#Spectator limits for cathedral map
#West wall
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=-1301,y=80,z=239,dx=3,dy=-130,dz=-639] run tp @s -1024 -5 -164 90 0
#North wall
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=-1300,y=80,z=-401,dx=639,dy=-130,dz=3] run tp @s -1024 -5 -164 90 0
#South wall
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=-661,y=80,z=240,dx=-639,dy=-130,dz=-3] run tp @s -1024 -5 -164 90 0
#East wall
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=-660,y=80,z=-400,dx=-3,dy=-130,dz=639] run tp @s -1024 -5 -164 90 0
#Bottom
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=-660,y=-50,z=-401,dx=-641,dy=3,dz=641] run tp @s -1024 -5 -164 90 0
#Top
execute if score PvpTimer pvptimer matches 1.. run execute as @e[x=-660,y=80,z=-401,dx=-641,dy=-3,dz=641] run tp @s -1024 -5 -164 90 0