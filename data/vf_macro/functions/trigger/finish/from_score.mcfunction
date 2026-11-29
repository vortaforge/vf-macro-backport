execute store result score #vf_macro.value vf_macro run scoreboard players get @s vfm_num
function vf_macro:api/data/from_score
tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"args.value = ","color":"white"},{"nbt":"value","storage":"vf_macro:args","color":"yellow"},{"text":" (data/from_score)","color":"white"}]
scoreboard players set @s vfm_num 0
scoreboard players set @s vfm_action 0
scoreboard players set @s vfm_step 0
