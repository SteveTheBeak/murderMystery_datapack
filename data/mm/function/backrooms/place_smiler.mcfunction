$summon minecraft:mannequin $(x) $(y) $(z) {Tags:["preset_smiler","smiler_$(n)"],profile:{id:$(uuid)},Rotation:[$(yaw)f,0f],hide_description:true,Invulnerable:1b,immovable:1b,equipment:{head:{id:"minecraft:player_head",components:{"minecraft:profile":{texture:"mm:entity/heads/smile_head"}}}}}
$summon minecraft:zombie $(x) $(y) $(z) {Tags:["smilerAI","ai_$(n)"],Silent:1b,Invulnerable:1b,PersistenceRequired:1b,IsBaby:0b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:false}]}

team join backrooms_monster @e[type=mannequin,tag=preset_smiler]
team join backrooms_monster @e[type=zombie,tag=smilerAI]