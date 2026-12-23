execute store result score #step mm_music run random value 1..2
execute if score #song mm_music matches 0 store result score #step mm_music run random value 1..3
scoreboard players operation #song mm_music += #step mm_music
execute if score #song mm_music matches 4.. run scoreboard players remove #song mm_music 3

execute if score #song mm_music matches 1 as @a at @s run playsound mm:music.neon_waves record @s ~ ~ ~ 0.1
execute if score #song mm_music matches 1 run scoreboard players set #timer mm_music 2295

execute if score #song mm_music matches 2 as @a at @s run playsound mm:music.orbit record @s ~ ~ ~ 0.1
execute if score #song mm_music matches 2 run scoreboard players set #timer mm_music 3180

execute if score #song mm_music matches 3 as @a at @s run playsound mm:music.technological_revolution record @s ~ ~ ~ 0.1
execute if score #song mm_music matches 3 run scoreboard players set #timer mm_music 2110