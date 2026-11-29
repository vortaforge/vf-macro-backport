execute unless score @s vfm_perm matches 3.. run function vf_macro:trigger/perm_denied
execute if score @s vfm_perm matches 3.. run scoreboard players set @s vfm_action 11
execute if score @s vfm_perm matches 3.. run scoreboard players set @s vfm_step 1
execute if score @s vfm_perm matches 3.. run clear @s minecraft:writable_book
execute if score @s vfm_perm matches 3.. run give @s minecraft:writable_book 1
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Page 1 = key name (looked up in replace_list then args.*) OR a full command/template string. Known keys: name, amount, player, msg, value, text, cmd, count, func...","color":"white"}]
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"[VF Macro Trigger] ","color":"gray"},{"text":"If you already set vf_macro:in.replace_list it will be used for key lookup.","color":"white"}]
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"[ SUBMIT ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Submit book (macro/template)"}}]
