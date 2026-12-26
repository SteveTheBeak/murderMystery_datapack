scoreboard players operation #id RangeId = @s RangeId
execute as @a[tag=range_out] if score @s RangeId = #id RangeId run function mm:shooting_range/sword
execute as @e[type=item_display,tag=range_blade] if score @s RangeId = #id RangeId run kill @s
kill @s