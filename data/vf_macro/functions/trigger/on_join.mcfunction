scoreboard players enable @s vfm_menu
scoreboard players enable @s vfm_submit
scoreboard players enable @s vfm_num

execute unless score @s vfm_perm matches -2147483648.. run scoreboard players set @s vfm_perm 0
execute unless score @s vfm_action matches -2147483648.. run scoreboard players set @s vfm_action 0
execute unless score @s vfm_step matches -2147483648.. run scoreboard players set @s vfm_step 0

tag @s add vfm_joined
tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Open the menu with: ","color":"white"},{"text":"/trigger vfm_menu set 1","color":"yellow"}]
