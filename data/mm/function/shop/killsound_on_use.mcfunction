advancement revoke @s only mm:shop/killsound_detect

#Consume the bone
clear @s minecraft:bone[minecraft:custom_data={mm_shop_killsound_real:1b}]

#Broadcast a (fake) kill sound to all players
execute as @s at @s run execute as @a at @s run playsound minecraft:entity.player.death player @s ~ ~ ~ 2 1.2