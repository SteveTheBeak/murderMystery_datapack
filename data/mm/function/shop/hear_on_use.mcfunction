advancement revoke @s only mm:shop/hear_detect

#Consume the sculk sensor
clear @s minecraft:sculk_sensor[minecraft:custom_data={mm_shop_hear_real:1b}]

#Give the player the ears head
item replace entity @s armor.head with player_head[minecraft:profile={texture:"mm:entity/heads/mutant_ears"},minecraft:enchantments={"minecraft:binding_curse":1}]

#Start timer
scoreboard players set #hearTimer timer 240