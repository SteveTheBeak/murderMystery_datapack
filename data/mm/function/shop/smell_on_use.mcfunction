advancement revoke @s only mm:shop/smell_detect

#Consume the rabbit foot
clear @s minecraft:rabbit_foot[minecraft:custom_data={mm_shop_smell_real:1b}]

#Clear all other armour stands to prevent spam
kill @e[tag=smell_pos]

#Summon an armour stand to locate nearest player
execute at @s run summon armor_stand ~ ~ ~ {Tags:["smell_pos"],Invisible:1b,Marked:1b,Invulnerable:1b}

#Give the player the nose head
item replace entity @s armor.head with player_head[minecraft:profile={texture:"mm:entity/heads/mutant_nose"},minecraft:enchantments={"minecraft:binding_curse":1}]

#Start timer
scoreboard players set #smellTimer timer 300