scoreboard players operation #fzHalf temp = #frenzyTimer temp
scoreboard players operation #fzHalf temp %= Const2 const
execute if score #frenzyTimer temp matches 1.. if score #fzHalf temp matches 0 as @a[team=detective,gamemode=!spectator] run function mm:shop/frenzy_shoot
execute if score #frenzyTimer temp matches 1.. run scoreboard players remove #frenzyTimer temp 1