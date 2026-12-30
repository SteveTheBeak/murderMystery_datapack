scoreboard players set @s GameInfo 0

#Only while a game is running (old chat messages stay clickable afterwards)
execute unless score PvpTimer pvptimer matches 0.. run return run tellraw @s {"text":"No game is running.","color":"red"}

tellraw @s {"text":"----- Game Info -----","color":"gold","bold":true}

#Map
execute if score MapSelectIndex config matches 0 run tellraw @s [{"text":"Map: ","color":"yellow"},{"text":"The Skeld","color":"white"}]
execute if score MapSelectIndex config matches 1 run tellraw @s [{"text":"Map: ","color":"yellow"},{"text":"Airship","color":"white"}]
execute if score MapSelectIndex config matches 2 run tellraw @s [{"text":"Map: ","color":"yellow"},{"text":"Palace","color":"white"}]
execute if score MapSelectIndex config matches 3 run tellraw @s [{"text":"Map: ","color":"yellow"},{"text":"Cruise","color":"white"}]
execute if score MapSelectIndex config matches 4 run tellraw @s [{"text":"Map: ","color":"yellow"},{"text":"Museum","color":"white"}]
execute if score MapSelectIndex config matches 5 run tellraw @s [{"text":"Map: ","color":"yellow"},{"text":"Backrooms","color":"white"}]
execute if score MapSelectIndex config matches 6 run tellraw @s [{"text":"Map: ","color":"yellow"},{"text":"Underwater Base","color":"white"}]
execute if score MapSelectIndex config matches 7 run tellraw @s [{"text":"Map: ","color":"yellow"},{"text":"Moon","color":"white"}]
execute if score MapSelectIndex config matches 8 run tellraw @s [{"text":"Map: ","color":"yellow"},{"text":"Cathedral","color":"white"}]

#Time limit and murderers
tellraw @s [{"text":"Time limit: ","color":"yellow"},{"score":{"name":"TimerLength","objective":"config"},"color":"white"},{"text":" minutes","color":"white"}]
tellraw @s [{"text":"Murderers: ","color":"yellow"},{"score":{"name":"MurdererCountLength","objective":"config"},"color":"white"}]

#Jester
execute unless score Jester roleFilter matches 1 run tellraw @s [{"text":"Jester: ","color":"yellow"},{"text":"enabled","color":"green"}]
execute if score Jester roleFilter matches 1 run tellraw @s [{"text":"Jester: ","color":"yellow"},{"text":"disabled","color":"red"}]

#Mutant
execute unless score Mutant roleFilter matches 1 run tellraw @s [{"text":"Mutant: ","color":"yellow"},{"text":"enabled","color":"green"}]
execute if score Mutant roleFilter matches 1 run tellraw @s [{"text":"Mutant: ","color":"yellow"},{"text":"disabled","color":"red"}]