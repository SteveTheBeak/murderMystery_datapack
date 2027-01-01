#Teleport armour stand to mutant
execute if score #smellTimer timer matches 1.. as @a[team=mutant] at @s run tp @n[tag=smell_pos] ~ ~-0.8 ~

#Have armour stand face nearest living player
execute as @e[tag=smell_pos] at @s run tp @s ~ ~ ~ facing entity @p[gamemode=!spectator,team=!mutant] eyes

#Show particles in direction of targetted player
execute as @n[tag=smell_pos] at @s run particle minecraft:dust{color:[0.863,0.98,0.184],scale:0.5} ^ ^2 ^2.1 0 0 0 0 1 force

#Decrement the timer
scoreboard players remove #smellTimer timer 1

#Kill the armour stand after the timer reaches the end
execute if score #smellTimer timer matches 1 run kill @e[tag=smell_pos]

#Remove the head when the timer reaches the end
execute if score #smellTimer timer matches 1 run item replace entity @a[team=mutant] armor.head with air