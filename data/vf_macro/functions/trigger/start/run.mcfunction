execute unless score @s vfm_perm matches 4.. run function vf_macro:trigger/perm_denied
execute if score @s vfm_perm matches 4.. run scoreboard players set @s vfm_action 10
execute if score @s vfm_perm matches 4.. run scoreboard players set @s vfm_step 1
execute if score @s vfm_perm matches 4.. run clear @s minecraft:writable_book
execute if score @s vfm_perm matches 4.. run give @s minecraft:writable_book 1
execute if score @s vfm_perm matches 4.. run tellraw @s [{"text":"[VF Macro Trigger] ","color":"aqua"},{"text":"Write the FULL command on page 1 (e.g. say Hello). Close the book, hold it, then:","color":"white"}]
execute if score @s vfm_perm matches 4.. run tellraw @s [{"text":"[ SUBMIT ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Submit book (macro/run)"}}]
