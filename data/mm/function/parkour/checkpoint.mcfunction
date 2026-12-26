$scoreboard players set @s ParkourCP $(cp)
execute if score @s ParkourCP matches 1.. run title @s actionbar [{"text":"Checkpoint ","color":"green"},{"score":{"name":"@s","objective":"ParkourCP"},"color":"green"},{"text":" reached!","color":"green"}]
execute at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1