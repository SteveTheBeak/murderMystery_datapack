kill @e[type=armor_stand,tag=mm_carry]
summon armor_stand ~ ~2 ~ {Marker:1b,Invisible:1b,NoGravity:1b,Tags:["mm_carry"]}
scoreboard players reset @a MutantThrow

#Timer for 5 seconds to throw
scoreboard players set #mutant MutantHold 100