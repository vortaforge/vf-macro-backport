execute unless score @s vfm_perm matches 3.. run function vf_macro:trigger/perm_denied
execute if score @s vfm_perm matches 3.. run scoreboard players set @s vfm_action 11
execute if score @s vfm_perm matches 3.. run scoreboard players set @s vfm_step 1
execute if score @s vfm_perm matches 3.. run clear @s minecraft:writable_book
execute if score @s vfm_perm matches 3.. run give @s minecraft:writable_book 1
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Write a known key on page 1 (name, amount, value, msg, text, player, cmd, func...). It must already exist in args.* via [17]. Multi-part join is not supported in this build — use one key.","color":"white"}]
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"[ SUBMIT ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Submit book (macro/template)"}}]
