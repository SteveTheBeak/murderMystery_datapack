execute as @s at @s run execute as @a[distance=17..] at @s run playsound minecraft:entity.player.death player @s ~ ~ ~ 2 1.2

clear @s

tag @a remove door_clicked
stopsound @a record mm:music.run_for_your_life

gamemode spectator @s
tellraw @s[tag=!mm_jester_shot,tag=!mm_was_murderer] {"text":"You died! You are now a ghost, and can protect innocents by body-blocking a flying sword, but only once.","color":"gray","italic":true}
tellraw @s[tag=mm_was_murderer] {"text":"You died! You are now a ghost!","color":"gray","italic":true}

title @s[tag=!mm_jester_shot] title {"text":"💀","color":"red"}

scoreboard players set @s deaths 0

execute store result storage mm:temp x int 1 run scoreboard players get @s LiveX
execute store result storage mm:temp y int 1 run scoreboard players get @s LiveY
execute store result storage mm:temp z int 1 run scoreboard players get @s LiveZ

execute store result score @s DeathX run data get storage mm:temp x
execute store result score @s DeathY run data get storage mm:temp y
execute store result score @s DeathZ run data get storage mm:temp z
tag @s add mm_dead
scoreboard players set @s EnforceTimer 2

execute store result storage mm:temp yaw float 1 run data get entity @s Rotation[0] 1
data modify storage mm:temp uuid set from entity @s UUID

function mm:death_manager/spawn_body with storage mm:temp
function mm:death_manager/tp_to_death with storage mm:temp

#If the detective died, announce it and drop their bow for someone to claim
execute if entity @s[team=detective] run tellraw @a {"text":"The detective has been killed!","color":"gold","bold":true}
#If detective dies in level run in the backrooms, teleport the bow out if level changes
execute if entity @s[team=detective,tag=door_clicked] if score MapSelectIndex config matches 5 if score @s Level matches 0 run data merge storage mm:temp {x:266,y:-55,z:-222}
execute if entity @s[team=detective,tag=door_clicked] if score MapSelectIndex config matches 5 if score @s Level matches 1 run data merge storage mm:temp {x:245,y:-50,z:-297}
execute if entity @s[team=detective,tag=door_clicked] if score MapSelectIndex config matches 5 if score @s Level matches 37 run data merge storage mm:temp {x:363,y:-42,z:-322}
#Clean old bows, redundancy
execute if entity @s[team=detective] run kill @e[type=item_display,tag=mm_detective_pickup]
execute if entity @s[team=detective] run function mm:death_manager/drop_detective_bow with storage mm:temp

#If a murderer died, despawn their sword immediately so it can't be picked up
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{mm_throw:1b}}}}] run kill @s
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{mm_fake:1b}}}}] run kill @s

#If anyone else killed the jester, they lose the challenge and the game continues
execute if entity @s[team=jester,tag=!mm_jester_shot] run tellraw @a {"text":"The Jester was killed and lost the challenge!","color":"light_purple","bold":true}
execute if entity @s[team=jester,tag=!mm_jester_shot] run tellraw @a [{"text":"The jester was: ","color":"light_purple"},{"selector":"@a[tag=mm_was_jester]","color":"light_purple"}]

#If the mutant dies, they lose the challenge and the game continues
execute if entity @s[team=mutant,tag=!mm_mutant_wrong] unless entity @a[tag=mm_mutant_won] run tellraw @a {"text":"The Mutant was killed and lost the challenge!","color":"dark_green","bold":true}
execute if entity @s[team=mutant,tag=mm_mutant_wrong] unless entity @a[tag=mm_mutant_won] run tellraw @a {"text":"The Mutant killed the wrong player and lost the challenge!","color":"dark_green","bold":true}
execute if entity @s[team=mutant] unless entity @a[tag=mm_mutant_won] run tellraw @a [{"text":"The Mutant was: ","color":"dark_green"},{"selector":"@a[tag=mm_was_mutant]","color":"dark_green"}]

#If the detective shot the jester, the jester wins - end the game
execute if entity @s[team=jester,tag=mm_jester_shot] run function mm:game/immediate_end

team leave @s

#If the mutant killed their target, the mutant wins - end the game
execute if entity @s[tag=mm_mutant_victim] run function mm:game/immediate_end

#If mutant's target dies from other causes and murderer is still alive, give the mutant a new target
execute if entity @s[tag=mm_mutant_target] unless entity @a[tag=mm_mutant_target,team=!] if entity @a[team=murderer] if entity @a[team=mutant] unless entity @a[tag=mm_mutant_won] run tellraw @a[team=mutant] {"text":"Your target was killed, so you will receive a new one.","color":"dark_green"}
execute if entity @s[tag=mm_mutant_target] unless entity @a[tag=mm_mutant_target,team=!] if entity @a[team=murderer] if entity @a[team=mutant] unless entity @a[tag=mm_mutant_won] run function mm:mutant/assign_target