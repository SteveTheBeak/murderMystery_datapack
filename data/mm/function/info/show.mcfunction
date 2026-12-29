$execute as @e[type=text_display,tag=info_display] run data modify entity @s text set from storage mm:info pages[$(index)]
$execute as @e[type=text_display,tag=info_footer] run data merge entity @s {text:{text:"« Left-click  |  Page $(page) / $(total)  |  Right-click »",color:"gray"}}

execute as @e[type=text_display,tag=info_display] run data modify entity @s alignment set value "center"
execute if score InfoPage config matches 7..8 as @e[type=text_display,tag=info_display] run data modify entity @s alignment set value "left"