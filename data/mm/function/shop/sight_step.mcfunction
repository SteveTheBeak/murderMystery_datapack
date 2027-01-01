#Stop once we've reached a target
execute if entity @a[tag=mm_mutant_target,team=!,distance=..1] run return 0

#Count this block, with a safety limit
scoreboard players add #dist distance 1
execute if score #dist distance matches 500.. run return 0

#Move one block toward the nearest target and repeat
execute facing entity @a[tag=mm_mutant_target,team=!,sort=nearest,limit=1] feet positioned ^ ^ ^1 run function mm:shop/sight_step