#Default: target is to the left
bossbar set mm:mutant_compass name "← Turn left"

#Target is to the right
execute facing entity @a[tag=mm_mutant_target,team=!,sort=nearest,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s rotated ~ 0 positioned ^1 ^ ^ if entity @s[distance=..1.4142] run bossbar set mm:mutant_compass name "Turn right →"

#Target is ahead (within about 30 degrees)
execute facing entity @a[tag=mm_mutant_target,team=!,sort=nearest,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s rotated ~ 0 positioned ^ ^ ^-1 if entity @s[distance=..0.52] run bossbar set mm:mutant_compass name "↑ Straight ahead"

#Target is behind
execute facing entity @a[tag=mm_mutant_target,team=!,sort=nearest,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s rotated ~ 0 positioned ^ ^ ^1 if entity @s[distance=..0.52] run bossbar set mm:mutant_compass name "↓ Turn around"