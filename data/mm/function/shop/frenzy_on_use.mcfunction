advancement revoke @s only mm:shop/frenzy_detect

#Don't waste the item if there is no detective to force
execute unless entity @a[team=detective,gamemode=!spectator] run return run tellraw @s {"text":"There is no detective right now!","color":"red"}

#Consume the arrow
clear @s minecraft:arrow[minecraft:custom_data={mm_shop_frenzy_real:1b}]

#Play a witch sound effect
execute at @a[team=detective] as @a[distance=..15] run playsound minecraft:entity.witch.celebrate master @s ~ ~ ~ 1 1

#Start the frenzy: 40 ticks = 2 seconds
scoreboard players set #frenzyTimer temp 40