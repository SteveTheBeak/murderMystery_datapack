advancement revoke @s only mm:shop/swap_detect

#Don't use up the item if there's nobody to swap with
execute unless entity @a[team=!jester,gamemode=!spectator] run return run tellraw @s {"text":"Nobody to swap with!","color":"red"}

#Consume the stick (ender pearl)
clear @s minecraft:stick[minecraft:custom_data={mm_shop_swap_real:1b}]

#Pick a random living player who isn't the jester
tag @a[team=!jester,gamemode=!spectator,sort=random,limit=1] add mm_swap_target

#Record both positions as markers
execute at @s run summon marker ~ ~ ~ {Tags:["mm_swap_a"]}
execute as @a[tag=mm_swap_target,limit=1] at @s run summon marker ~ ~ ~ {Tags:["mm_swap_b"]}

#Record each player's orientation on their marker
data modify entity @e[type=marker,tag=mm_swap_a,limit=1] Rotation set from entity @s Rotation
execute as @a[tag=mm_swap_target,limit=1] run data modify entity @e[type=marker,tag=mm_swap_b,limit=1] Rotation set from entity @s Rotation

#Swap: each player goes to the other's marker
tp @s @e[type=marker,tag=mm_swap_b,limit=1]
tp @a[tag=mm_swap_target,limit=1] @e[type=marker,tag=mm_swap_a,limit=1]

#Feedback
execute at @s run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 1
execute as @a[tag=mm_swap_target] at @s run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 1

#Clean up
kill @e[type=marker,tag=mm_swap_a]
kill @e[type=marker,tag=mm_swap_b]
tag @a remove mm_swap_target