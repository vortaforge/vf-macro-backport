execute unless score @s vfm_perm matches 4.. run function vf_macro:trigger/perm_denied
execute if score @s vfm_perm matches 4.. run scoreboard players set @s vfm_action 13
execute if score @s vfm_perm matches 4.. run scoreboard players set @s vfm_step 1
execute if score @s vfm_perm matches 4.. run clear @s minecraft:writable_book
execute if score @s vfm_perm matches 4.. run give @s minecraft:writable_book 1
execute if score @s vfm_perm matches 4.. run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Write the FULL command on page 1, including 'function ' (e.g. function mypack:test). Result in ~2 ticks.","color":"white"}]
execute if score @s vfm_perm matches 4.. run tellraw @s [{"text":"[ SUBMIT ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Submit book (if_function/run)"}}]
