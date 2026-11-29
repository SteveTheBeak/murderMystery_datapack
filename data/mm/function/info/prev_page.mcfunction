data remove entity @s attack
execute unless score InfoPages config matches 1.. run return 0
execute at @s run playsound minecraft:ui.button.click block @a ~ ~ ~ 1 1.2

scoreboard players remove InfoPage config 1
scoreboard players operation InfoPage config += InfoPages config
scoreboard players operation InfoPage config %= InfoPages config
function mm:info/refresh