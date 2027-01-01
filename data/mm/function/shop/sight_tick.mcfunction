#Count the distance from the mutant to the nearest target
scoreboard players set #dist distance 0
execute as @a[team=mutant] at @s if entity @a[tag=mm_mutant_target,team=!] run function mm:shop/sight_step

#Show it to the mutant only
execute if entity @a[tag=mm_mutant_target,team=!] run title @a[team=mutant] actionbar [{"text":"Your target is "},{"score":{"name":"#dist","objective":"distance"}},{"text":" blocks away"}]

#Show the compass to the mutant
bossbar set mm:mutant_compass players @a[team=mutant]
bossbar set mm:mutant_compass visible true
execute as @a[team=mutant] at @s if entity @a[tag=mm_mutant_target,team=!] run function mm:shop/mutant_compass

#Decrement the timer
scoreboard players remove #sightTimer timer 1

#Remove the head when the timer reaches the end
execute if score #sightTimer timer matches 1 run item replace entity @a[team=mutant] armor.head with air

#Hide the compass when the timer ends or there's no target
execute if score #sightTimer timer matches ..0 run bossbar set mm:mutant_compass visible false
execute unless entity @a[tag=mm_mutant_target,team=!] run bossbar set mm:mutant_compass visible false