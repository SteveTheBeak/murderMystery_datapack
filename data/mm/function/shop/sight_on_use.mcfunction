advancement revoke @s only mm:shop/sight_detect

#Consume the ender eye
clear @s minecraft:ender_eye[minecraft:custom_data={mm_shop_sight_real:1b}]

#Give the player the eye head
item replace entity @s armor.head with player_head[minecraft:profile={texture:"mm:entity/heads/mutant_eye"},minecraft:enchantments={"minecraft:binding_curse":1}]

#Start timer
scoreboard players set #sightTimer timer 160