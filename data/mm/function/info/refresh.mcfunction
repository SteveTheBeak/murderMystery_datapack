#Count the pages
execute store result score InfoPages config run data get storage mm:info pages
execute if score InfoPages config matches 0 run return 0

#Keep the current page in range if pages were removed
execute if score InfoPage config >= InfoPages config run scoreboard players set InfoPage config 0

#Macro arguments: 0-based index, 1-based page number, total
execute store result storage mm:info args.index int 1 run scoreboard players get InfoPage config
scoreboard players operation #infoShown temp = InfoPage config
scoreboard players add #infoShown temp 1
execute store result storage mm:info args.page int 1 run scoreboard players get #infoShown temp
execute store result storage mm:info args.total int 1 run scoreboard players get InfoPages config

function mm:info/show with storage mm:info args