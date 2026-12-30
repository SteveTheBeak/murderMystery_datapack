#Pick a random map that hasn't been removed from the randomizer
execute store result score MapSelectIndex config run random value 0..8
scoreboard players operation MapProbe config = MapSelectIndex config
function mm:lobby/read_map_filter
execute if score MapFilterOff config matches 1 run function mm:game/pick_random_map