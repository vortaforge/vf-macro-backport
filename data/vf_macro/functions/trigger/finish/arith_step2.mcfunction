execute store result storage vf_macro:in b int 1 run scoreboard players get @s vfm_num
scoreboard players set @s vfm_num 0
scoreboard players set @s vfm_step 3
clear @s minecraft:writable_book
give @s minecraft:writable_book 1
tellraw @s [{"text":"[VF Macro Trigger] data/arith - step 3/3 ","color":"aqua"},{"text":"Write the op on page 1: add sub mul div mod min max","color":"white"}]
tellraw @s [{"text":"[ SUBMIT ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Submit book (data/arith)"}}]
