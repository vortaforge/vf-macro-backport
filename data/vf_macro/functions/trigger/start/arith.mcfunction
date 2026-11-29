execute unless score @s vfm_perm matches 1.. run function vf_macro:trigger/perm_denied
execute if score @s vfm_perm matches 1.. run scoreboard players set @s vfm_action 18
execute if score @s vfm_perm matches 1.. run scoreboard players set @s vfm_step 1
execute if score @s vfm_perm matches 1.. run tellraw @s [{"text":"[VF Macro Trigger] data/arith - step 1/3 ","color":"aqua"},{"text":"Enter 'a': /trigger vfm_num set <number>  then:","color":"white"}]
execute if score @s vfm_perm matches 1.. run tellraw @s [{"text":"[ CONTINUE ]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger vfm_submit set 1"},"hoverEvent":{"action":"show_text","value":"Continue (data/arith)"}}]
