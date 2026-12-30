#START BUTTON | PATH 1.4

data remove entity @s interaction
playsound minecraft:ui.button.click block @a -40 -55 3 1 1.2
scoreboard players operation OldState temp = GameActive config

#TEST IF GAME CAN START | PATH 1.4.1
execute if score OldState temp matches 0 run function mm:game/try_start_game

#CANCEL GAME | PATH 1.4.2
execute if score OldState temp matches 1 run function mm:game/cancel_game