execute store result score @s TempCalc run xp query @s levels
execute if score @s TempCalc = @s gold run return 0
execute store result storage mm:xp gold int 1 run scoreboard players get @s gold
function mm:gold/set_level with storage mm:xp
execute if items entity @s inventory.0 minecraft:gold_ingot[minecraft:custom_data={mm_shop_gold:1b}] run function mm:shop/shop_menu