Spawn timer duration text:
/summon minecraft:interaction ~ ~1.0 ~-0.2 {Tags:["setting_timer"],width:1.0,height:1.0}
/summon minecraft:text_display ~ ~1.5 ~-0.2 {Tags:["setting_timer_display"],text:'{"text":"Time limit: 5 minutes"}',billboard:"fixed"}
Edit display:
/data merge entity @e[tag=setting_timer_display,limit=1] {text:{text:"Time limit: 5 minutes",color:"yellow",bold:false}}

Spawn murderer count text:
/summon minecraft:interaction ~ ~1.0 ~-0.2 {Tags:["setting_murderer_count"],width:1.0,height:1.0}
/summon minecraft:text_display ~ ~1.5 ~-0.2 {Tags:["setting_murderer_count_display"],text:'Murderers: 1',billboard:"fixed"}

Spawn map select text:
/summon minecraft:interaction ~ ~1.0 ~-0.2 {Tags:["map_select"],width:1.0,height:1.0}
/summon minecraft:text_display ~ ~1.5 ~-0.2 {Tags:["map_select_display"],text:'Map: The Skeld',billboard:"fixed"}

Spawn start button:
/summon minecraft:interaction ~ ~1.0 ~-0.2 {Tags:["start_button"],width:1.0,height:1.0}
/summon minecraft:text_display ~ ~1.5 ~-0.2 {Tags:["start_button_display"],text:{text:"START GAME",color:"green",bold:true},billboard:"fixed"}

Spawn map filter button:
/summon minecraft:interaction ~ ~1.0 ~-0.2 {Tags:["filter_map"],width:1.0,height:1.0}
/summon minecraft:text_display ~ ~1.5 ~-0.2 {Tags:["filter_map_display"],text:'{"text":"Toggle map: "}',billboard:"fixed"}

Spawn role filter button:
/summon minecraft:interaction ~ ~1.0 ~-0.2 {Tags:["filter_role"],width:1.0,height:1.0}
/summon minecraft:text_display ~ ~1.5 ~-0.2 {Tags:["filter_role_display"],text:{text:"Toggle role: ",color:"green"},billboard:"fixed"}

Spawn game master button:
/summon minecraft:interaction ~ ~1.0 ~-0.2 {Tags:["gm_button"],width:1.0,height:1.0}
/summon minecraft:text_display ~ ~1.5 ~-0.2 {Tags:["gm_button_display"],text:{text:"Vote for Game Master",color:"green"},billboard:"fixed"}

Spawn shop toggle buttons:
Innocent:
/summon minecraft:interaction ~-0.2 ~1.0 ~ {Rotation:[-90f,0f],Tags:["innocent_shop"],width:1.0,height:1.0}
/summon minecraft:text_display ~-0.2 ~1.5 ~ {Rotation:[-90f,0f],Tags:["innocent_shop_display"],text:{text:"Innocent",color:"green"},billboard:"fixed"}
Detective:
/summon minecraft:interaction ~-0.2 ~1.0 ~ {Rotation:[-90f,0f],Tags:["detective_shop"],width:1.0,height:1.0}
/summon minecraft:text_display ~-0.2 ~1.5 ~ {Rotation:[-90f,0f],Tags:["detective_shop_display"],text:{text:"Detective",color:"blue"},billboard:"fixed"}
Murderer:
/summon minecraft:interaction ~-0.2 ~1.0 ~ {Rotation:[-90f,0f],Tags:["murderer_shop"],width:1.0,height:1.0}
/summon minecraft:text_display ~-0.2 ~1.5 ~ {Rotation:[-90f,0f],Tags:["murderer_shop_display"],text:{text:"Murderer",color:"red"},billboard:"fixed"}
Jester:
/summon minecraft:interaction ~-0.2 ~1.0 ~ {Rotation:[-90f,0f],Tags:["jester_shop"],width:1.0,height:1.0}
/summon minecraft:text_display ~-0.2 ~1.5 ~ {Rotation:[-90f,0f],Tags:["jester_shop_display"],text:{text:"Jester",color:"light_purple"},billboard:"fixed"}
Mutant:
/summon minecraft:interaction ~-0.2 ~1.0 ~ {Rotation:[-90f,0f],Tags:["mutant_shop"],width:1.0,height:1.0}
/summon minecraft:text_display ~-0.2 ~1.5 ~ {Rotation:[-90f,0f],Tags:["mutant_shop_display"],text:{text:"Mutant",color:"dark_green"},billboard:"fixed"}

Personal stats display
/summon minecraft:text_display ~ ~ ~ {Rotation:[90f,0f],Tags:["stats_display"],text:{text:"Stats",color:"green"},billboard:"fixed"}
Leaderboard display
/summon minecraft:text_display ~ ~ ~ {Rotation:[90f,0f],Tags:["leaderboard_display","leaderboard_left"],text:{text:"leaderboard",color:"green"},billboard:"fixed"}

Info board display
/summon minecraft:text_display -21.3 -53.5 26.0 {Rotation:[90f,0f],Tags:["info_display"],alignment:"center",line_width:300,default_background:1b,billboard:"fixed",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}
/summon minecraft:text_display -21.3 -54.0 26.0 {Rotation:[90f,0f],Tags:["info_footer"],alignment:"center",background:0,brightness:{sky:15,block:15},billboard:"fixed",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.7f,0.7f,0.7f]},line_width:400}
/summon minecraft:interaction -20.0 -54.5 26.0 {Tags:["info_board"],width:3.0,height:1.0,response:true}


Block entities:
Backrooms rifts (multiple doors)
this example moves the block entity towards negative z direction by 0.05 blocks from the block you stand on
/execute align xyz positioned ~ ~ ~ run summon minecraft:block_display ~ ~ ~-0.05 {block_state:{id:"minecraft:stripped_bamboo_block"},Tags:["backrooms_rift",door1]}

level run door:
/execute align xyz run summon minecraft:block_display ~ ~ ~ {block_state:{id:"minecraft:dark_oak_door",properties:{half:"lower"}},Tags:["run_door0"]}
/execute align xyz run summon minecraft:block_display ~ ~1 ~ {block_state:{id:"minecraft:dark_oak_door",properties:{half:"upper"}},Tags:["run_door0"]}
/summon minecraft:interaction ~ ~ ~ {Tags:["run_door_interaction0"],width:1.0,height:2.0}

Debug:
/scoreboard players set DebugMode config [0 or 1]

Resource pack SHA1:
certutil -hashfile mm_resources.zip SHA1

To do:
-Murderers see each other
-Detective knows when they kill murderer

Maybe
- Innocent tasks?
- Emergency Meeting / Voting mechanic?
- Innocent Tester?

Bugs:



Run the following command to lock every container:
/data merge block <x> <y> <z> {lock:{id:"minecraft:any",count:1,components:{"minecraft:custom_name":'"do_not_open_ever"'}}}

Same but for item frames:
execute as @e[type=item_frame,distance=..50] run data merge entity @s {Fixed:1b}

Lock armour stands:
/data merge entity @e[type=armor_stand,limit=1,sort=nearest] {DisabledSlots:4144959}


Top priority:
Compass for murderer, either appears in inventory last 3-5 min or a buyable item that becomes free

Map filter

Replace speed for innocent shop:
Footprint tracking mechanic as an item for innocent?

New Role?:
Jester: One jester, wins if detective kills them, to balance, jester gets no items

Mutant: One mutant, part of innocent team, buyable enhanced hearing item that picks up on murderer heart beats, buyable enhanced smell item that makes a pointer to every player in the game, to balance mutant is completely defenceless

Medic: One medic, part of innocent team, buyable revive item, 15 gold?

Spectator quality of life:
Spiritual guidance mechanic? If spectating murderer, murderer gets a glimpse of the closest innocent, etc

New idea: Voting in lobby for "Game master", who has sole control over settings and start button. Player who gets majority votes becomes game master, and if majority vote to change the game master, the role is removed from them

Small reminders:
Update lobby guide book
Add descriptions under role titles when game starts


************NEW MAP ADDITIONS************

apply_map_select_value.mcfunction

 Add the new map’s line:
  execute if score MapSelectIndex config matches N as @e[type=text_display,tag=map_select_display,limit=1] run data merge entity @s {text:{text:"Map: <Name>",color:"yellow",bold:false}}
 Change the Random line from matches 9 to matches R.

apply_map_coords.mcfunction

 Add 5 lines: MapCenterX, MapCenterZ, MapRadius, MapMaxHeight, MapMinHeight, each execute if score MapSelectIndex config matches N run scoreboard players set <name> config <value>.

cycle_map_select.mcfunction

 Wrap: matches 10.. → matches R+1...

cycle_map_select_back.mcfunction

 Wrap: set MapSelectIndex config 9 → R.

start_game.mcfunction

 Line 9 (MapWasRandom): change matches 9 to matches R.
 Line 10 (function mm:game/pick_random_map): change matches 9 to matches R.
 Add a time-of-day line (noon or midnight): execute if score MapSelectIndex config matches N run time set minecraft:noon

end_game.mcfunction

 Two lines set the Random index (around lines 8 and 26): change both from 9 to R.

cancel_game.mcfunction

 One line sets Random: change from 9 to R.

check_player_height.mcfunction

 Add the fallback pair with a safe tp spot:
  #If map is <name>
  execute if score @s temp < MapMinHeight config if score MapSelectIndex config matches N if score @s retries matches 6.. run tp @s <x> <y> <z>
  execute if score @s temp < MapMinHeight config if score MapSelectIndex config matches N if score @s retries matches 6.. run scoreboard players set @s retries 0

gold/spawn.mcfunction

 Add:
  execute if score MapSelectIndex config matches N as @e[tag=<name>_gold,tag=!gold_active,sort=random,limit=1] at @s run function mm:gold/spawn_at_stand

gold/gold_tick.mcfunction

 Add the drop-rate line:
  #<Name> - Drop gold every X-Y seconds
  execute if score MapSelectIndex config matches N if score GoldTimer gold matches 0 store result score GoldTimer gold run random value <min>..<max>

(ticks, 20 = 1s)

Map filter files (new)

pick_random_map.mcfunction

 random value 0..8 → 0..N.

read_map_filter.mcfunction

 Add:
  execute if score MapProbe config matches N store success score MapFilterOff config if score <Name> mapFilter matches 1

The fake player name (<Name>) must be the same one you use in the toggle file below.

apply_map_filter.mcfunction

 Add the text line:
  execute if score MapFilterIndex config matches N as @e[type=text_display,tag=filter_map_display,limit=1] run data merge entity @s {text:{text:"Toggle map: <Name>",color:"yellow",bold:false}}

cycle_map_filter_toggle.mcfunction

 Add the flip line:
  execute if score MapFilterIndex config matches N store success score <Name> mapFilter unless score <Name> mapFilter matches 1
 Update the last-map guard. Both if score MapsOff config matches 8.. lines become matches N.. (map count − 1 after you add the map).

cycle_map_filter.mcfunction

 Wrap: matches 9.. → matches N+1..




 CREDITS: (ADD IN)
 Music: 'Neon Waves' by Icosphere on #Uppbeat https://uppbeat.io/c/icosphere
License code: U2L8GKKGCKWTROZY

Music: 'Orbit' by D0d on #Uppbeat https://uppbeat.io/c/d0d
License code: UBCYHPT4TUETHPZE

Music: 'Technological Revolution' by Pecan Pie on #Uppbeat https://uppbeat.io/c/pecan-pie
License code: 2IAWRJCXATCPSEPR