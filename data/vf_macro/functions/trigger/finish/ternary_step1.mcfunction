execute store result storage vf_macro:in cond int 1 run scoreboard players get @s vfm_num
scoreboard players set @s vfm_num 0
scoreboard players set @s vfm_step 2
clear @s minecraft:writable_book
give @s minecraft:writable_book 1
tellraw @s [{"text":"[VF Macro Trigger] data/ternary - step 2/2 ","color":"aqua"},{"text":"Write page 1=then, page 2=else.","color":"white"}]
tellraw @s [{"text":"[ SUBMIT ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Submit book (data/ternary)"}}]
