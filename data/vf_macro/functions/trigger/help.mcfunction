# Public action 21 — perm 0 (everyone)
tellraw @s [{"text":"===== Permission Levels (similar to vanilla op levels, 0-4) =====","color":"gold"}]
tellraw @s [{"text":"Your level: ","color":"gray"},{"score":{"name":"@s","objective":"vfm_perm"},"color":"yellow"}]
tellraw @s [{"text":"0","color":"white"},{"text":" = menu/help only","color":"gray"}]
tellraw @s [{"text":"1","color":"white"},{"text":" = return/value/set/arith/ternary/defaults/from_storage/from_score","color":"gray"}]
tellraw @s [{"text":"3","color":"white"},{"text":" = + macro/template, macro/parts","color":"gray"}]
tellraw @s [{"text":"4","color":"white"},{"text":" = + macro/run (full command), if_function/run (highest risk)","color":"gray"}]
tellraw @s [{"text":"An admin sets the level on the server with:","color":"gray"}]
tellraw @s [{"text":"/scoreboard players set <player> vfm_perm <0-4>","color":"aqua"}]
