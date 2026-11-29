execute unless score @s vfm_perm matches 3.. run function vf_macro:trigger/perm_denied
execute if score @s vfm_perm matches 3.. run scoreboard players set @s vfm_action 12
execute if score @s vfm_perm matches 3.. run scoreboard players set @s vfm_step 1
execute if score @s vfm_perm matches 3.. run clear @s minecraft:writable_book
execute if score @s vfm_perm matches 3.. run give @s minecraft:writable_book 1
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Write one item per page (up to 5). Each page can be:","color":"white"}]
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"  • full command  (contains a space)  → run as-is","color":"gray"}]
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"  • key name      (no space)          → looked up in replace_list then args.*","color":"gray"}]
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"Close the book, hold it, then:","color":"white"}]
execute if score @s vfm_perm matches 3.. run tellraw @s [{"text":"[ SUBMIT ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Submit book (macro/parts)"}}]
