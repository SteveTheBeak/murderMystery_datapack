#Ticks left, rounded up to seconds
scoreboard players operation @s TempCalc = @s MutantCooldown
scoreboard players add @s TempCalc 19
scoreboard players operation @s TempCalc /= #20 MutantCooldown
execute if score @s TempCalc matches 2.. run title @s actionbar [{"text":"Grab ready in ","color":"red"},{"score":{"name":"@s","objective":"TempCalc"},"color":"red"},{"text":" seconds","color":"red"}]
execute if score @s TempCalc matches 1 run title @s actionbar [{"text":"Grab ready in ","color":"red"},{"score":{"name":"@s","objective":"TempCalc"},"color":"red"},{"text":" second","color":"red"}]