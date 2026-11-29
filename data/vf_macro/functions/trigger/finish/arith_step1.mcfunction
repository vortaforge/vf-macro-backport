execute store result storage vf_macro:in a int 1 run scoreboard players get @s vfm_num
scoreboard players set @s vfm_num 0
scoreboard players set @s vfm_step 2
tellraw @s [{"text":"[VF Macro Trigger] data/arith - step 2/3 ","color":"aqua"},{"text":"Enter 'b': /trigger vfm_num set <number>  then:","color":"white"}]
tellraw @s [{"text":"[ CONTINUE ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Confirm b value"}}]
