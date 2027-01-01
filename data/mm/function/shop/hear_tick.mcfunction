#Play heartbeat sound at murderer's position
scoreboard players set #interval timer 22
scoreboard players set #remainder timer 0
scoreboard players operation #remainder timer = #hearTimer timer
scoreboard players operation #remainder timer %= #interval timer
execute if score #remainder timer matches 0 run execute as @a[team=mutant] at @a[team=murderer] run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1 1

#Decrement the timer
scoreboard players remove #hearTimer timer 1

#Remove the head when the timer reaches the end
execute if score #hearTimer timer matches 1 run item replace entity @a[team=mutant] armor.head with air