kill @e[type=mannequin,tag=preset_smiler]
kill @e[type=zombie,tag=smilerAI]
tag @a remove has_smiler

data merge storage mm:mannequin {n:1,x:306,y:-56,z:-295,yaw:0}
execute as @r[gamemode=!spectator,tag=!has_smiler] run function mm:backrooms/smiler_for_player
data merge storage mm:mannequin {n:2,x:275,y:-56,z:-271,yaw:90}
execute as @r[gamemode=!spectator,tag=!has_smiler] run function mm:backrooms/smiler_for_player
data merge storage mm:mannequin {n:3,x:218,y:-56,z:-300,yaw:180}
execute as @r[gamemode=!spectator,tag=!has_smiler] run function mm:backrooms/smiler_for_player
data merge storage mm:mannequin {n:4,x:244,y:-56,z:-324,yaw:-90}
execute as @r[gamemode=!spectator,tag=!has_smiler] run function mm:backrooms/smiler_for_player
data merge storage mm:mannequin {n:5,x:275,y:-56,z:-326,yaw:0}
execute as @r[gamemode=!spectator,tag=!has_smiler] run function mm:backrooms/smiler_for_player